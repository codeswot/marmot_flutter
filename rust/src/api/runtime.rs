//! Hot-restart-safe open. A Dart hot restart kills the isolate that opened an instance but leaves
//! the Rust side alive, with Dart callbacks that can never answer. The registry remembers the
//! isolate that opened each instance (a port it keeps alive), so a later open can tell a stale
//! instance (isolate gone) from a busy one (isolate alive).

use std::collections::HashMap;
use std::path::{Component, Path, PathBuf};
use std::sync::{Arc, LazyLock, Mutex, Weak};
use std::time::{Duration, Instant};

use super::generated::objects::Marmot;
use super::generated::types::MarmotKitError;

// Weak: upstream holds the root until the last handle drops, so a strong ref here would keep a
// disposed instance (and its root) alive.
struct Entry {
    marmot: Weak<upstream::Marmot>,
    owner_port: i64,
}

type Slot = Arc<Mutex<Option<Entry>>>;

static REGISTRY: LazyLock<Mutex<HashMap<PathBuf, Slot>>> = LazyLock::new(Default::default);

/// Canonical form of `path` even when it does not exist yet: canonicalize the deepest existing
/// ancestor and append the rest. Never creates anything (upstream creates the root with its own
/// mode).
fn registry_key(path: &str) -> PathBuf {
    let mut rest: Vec<std::ffi::OsString> = Vec::new();
    // Absolute first, so a relative root that does not exist yet gets the same key as its absolute form.
    let mut base = std::path::absolute(path).unwrap_or_else(|_| PathBuf::from(path));
    loop {
        if let Ok(real) = std::fs::canonicalize(&base) {
            base = real;
            break;
        }
        match (
            base.file_name().map(|n| n.to_owned()),
            base.parent().map(Path::to_path_buf),
        ) {
            (Some(name), Some(parent)) => {
                rest.push(name);
                base = parent;
            }
            // `..` has no file_name: resolve it lexically against what is left.
            (None, Some(parent))
                if matches!(base.components().next_back(), Some(Component::ParentDir)) =>
            {
                base = parent.parent().map(Path::to_path_buf).unwrap_or(parent);
            }
            _ => break,
        }
    }
    base.extend(rest.iter().rev());
    base
}

pub(crate) fn owner_alive(port: i64) -> bool {
    // Posting to a closed port fails. A live isolate ignores the message.
    allo_isolate::Isolate::new(port).post(0i64)
}

/// How long an open waits for another instance of the same root in this process to close.
const CLOSE_WAIT: Duration = Duration::from_secs(10);

/// Runs one of upstream's `Marmot` constructors (`construct`) for the root at `root`.
///
/// `owner_port` is a native port of a receive port the calling isolate keeps open for its
/// lifetime. Another instance of the root in this process is handled first:
///
/// - Its owner is gone (hot restart, exited isolate): it is shut down and closed, then replaced.
/// - Its owner is alive: the open waits up to [`CLOSE_WAIT`] for it to close, as when Android
///   starts a new engine while the old one is still closing the root. Still open after that,
///   construction goes ahead and upstream answers `RuntimeBusy`.
///
/// A root held by another process is upstream's alone: it answers `RuntimeBusy` at once.
///
/// Runs on frb's thread pool, which has no Tokio runtime, so upstream uses its own runtime like
/// any other host. The map lock is held only to find the root's slot; the slot's lock is held
/// throughout, so opens of one root run one at a time.
pub(crate) fn open(
    root: &str,
    owner_port: i64,
    construct: impl FnOnce() -> Result<Arc<upstream::Marmot>, upstream::MarmotKitError>,
) -> Result<Marmot, MarmotKitError> {
    let slot = REGISTRY
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .entry(registry_key(root))
        .or_default()
        .clone();
    let mut live = slot.lock().unwrap_or_else(|e| e.into_inner());
    let deadline = Instant::now() + CLOSE_WAIT;
    // An entry that no longer upgrades was dropped, and a closed one released the root: nothing
    // to wait for. Upstream drops its root lease before it reports the storage closed.
    while let Some((old, owner_port)) = live.as_ref().and_then(|e| {
        e.marmot
            .upgrade()
            .filter(|m| !m.storage_is_closed())
            .map(|m| (m, e.owner_port))
    }) {
        if !owner_alive(owner_port) {
            // Stale: its Dart callbacks died with the old isolate. Result ignored; upstream closes
            // every database even on error.
            let _ = futures::executor::block_on(super::executor::run(async move {
                old.__ffi_shutdown_and_close().await
            }));
            break;
        }
        if Instant::now() >= deadline {
            break;
        }
        drop(old);
        std::thread::sleep(Duration::from_millis(50));
    }
    let marmot = construct()?;
    *live = Some(Entry {
        marmot: Arc::downgrade(&marmot),
        owner_port,
    });
    Ok(Marmot::from(marmot))
}

#[cfg(all(test, unix))]
mod tests {
    use super::registry_key;

    #[test]
    fn key_is_stable_for_a_root_that_does_not_exist_yet() {
        let base = std::env::temp_dir().join(format!("marmot_key_{}", std::process::id()));
        std::fs::create_dir_all(base.join("real")).unwrap();
        std::os::unix::fs::symlink(base.join("real"), base.join("link")).unwrap();
        let before = [
            registry_key(base.join("real/sub").to_str().unwrap()),
            registry_key(base.join("link/sub").to_str().unwrap()),
            registry_key(base.join("real/x/../sub/").to_str().unwrap()),
            registry_key(base.join("real/./sub").to_str().unwrap()),
        ];
        std::fs::create_dir(base.join("real/sub")).unwrap();
        let after = registry_key(base.join("link/sub").to_str().unwrap());
        std::fs::remove_dir_all(&base).unwrap();
        assert!(
            before.iter().all(|k| *k == after),
            "{before:?} vs {after:?}"
        );
    }
}
