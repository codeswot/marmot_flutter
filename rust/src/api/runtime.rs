//! Hot-restart-safe open. A Dart hot restart kills the isolate that opened an instance but leaves
//! the Rust side alive, with Dart callbacks that can never answer. The registry remembers each
//! instance's owner isolate (a port the opener keeps alive) so a later open can tell a stale
//! instance (owner gone) from a genuinely busy one (owner alive).

use std::collections::HashMap;
use std::path::{Component, Path, PathBuf};
use std::sync::{Arc, LazyLock, Mutex};

use super::generated::objects::Marmot;
use super::generated::types::{MarmotKitError, MarmotOptions};

struct Entry {
    marmot: Arc<upstream::Marmot>,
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
        match (base.file_name().map(|n| n.to_owned()), base.parent().map(Path::to_path_buf)) {
            (Some(name), Some(parent)) => {
                rest.push(name);
                base = parent;
            }
            // `..` has no file_name: resolve it lexically against what is left.
            (None, Some(parent)) if matches!(base.components().next_back(), Some(Component::ParentDir)) => {
                base = parent.parent().map(Path::to_path_buf).unwrap_or(parent);
            }
            _ => break,
        }
    }
    base.extend(rest.iter().rev());
    base
}

fn owner_alive(port: i64) -> bool {
    // A closed port makes the post fail. The owner ignores the message.
    allo_isolate::Isolate::new(port).post(0i64)
}

/// Opens the Marmot app at `root_path`.
///
/// `owner_port` is a native port of a receive port the calling isolate keeps open for its
/// lifetime. A live instance whose owner is still alive is not shared: construction goes ahead
/// and upstream answers `RuntimeBusy`. A live instance whose owner is gone (hot restart, exited
/// isolate) is shut down and closed first, then replaced using the caller's options.
///
/// Runs on frb's thread pool, which has no Tokio runtime, so upstream uses its own runtime like
/// any other host. The map lock is held only to find the root's slot.
pub fn open_marmot(root_path: String, relay_urls: Vec<String>, options: MarmotOptions, owner_port: i64) -> Result<Marmot, MarmotKitError> {
    let slot = REGISTRY.lock().unwrap_or_else(|e| e.into_inner()).entry(registry_key(&root_path)).or_default().clone();
    let mut live = slot.lock().unwrap_or_else(|e| e.into_inner());
    if let Some(old) = live.take_if(|e| !e.marmot.storage_is_closed() && !owner_alive(e.owner_port)) {
        // Stale: its Dart callbacks died with the old isolate. Result ignored; upstream closes every
        // database even on error.
        let _ = futures::executor::block_on(super::executor::run(async move { old.marmot.__ffi_shutdown_and_close().await }));
    }
    let marmot = upstream::Marmot::new_with_configuration(root_path, relay_urls, options.into())?;
    *live = Some(Entry { marmot: marmot.clone(), owner_port });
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
        assert!(before.iter().all(|k| *k == after), "{before:?} vs {after:?}");
    }
}
