//! Hot-restart-safe open. A Dart hot restart drops every Dart handle but leaves the Rust side
//! alive, so a second open of the same root would fail with `RuntimeBusy`. The registry keeps the
//! live instance per root and hands it back.

use std::collections::HashMap;
use std::path::PathBuf;
use std::sync::{Arc, LazyLock, Mutex};

use super::generated::objects::Marmot;
use super::generated::types::{MarmotKitError, MarmotOptions};

type Slot = Arc<Mutex<Option<Arc<upstream::Marmot>>>>;

static REGISTRY: LazyLock<Mutex<HashMap<PathBuf, Slot>>> = LazyLock::new(Default::default);

/// Returns the live instance for `root_path` (`!storage_is_closed()`), else constructs one and
/// registers it, replacing a closed one. Runs on frb's thread pool, which has no Tokio runtime,
/// so upstream uses its own runtime like any other host.
///
/// The map lock is held only to find the root's slot; construction holds just that root's slot,
/// so a slow open of one root never blocks another.
pub fn open_marmot(root_path: String, relay_urls: Vec<String>, options: MarmotOptions) -> Result<Marmot, MarmotKitError> {
    let key = std::fs::canonicalize(&root_path).unwrap_or_else(|_| PathBuf::from(&root_path));
    let slot = REGISTRY.lock().unwrap_or_else(|e| e.into_inner()).entry(key).or_default().clone();
    let mut live = slot.lock().unwrap_or_else(|e| e.into_inner());
    if let Some(m) = live.as_ref().filter(|m| !m.storage_is_closed()) {
        return Ok(Marmot::from(m.clone()));
    }
    let m = upstream::Marmot::new_with_configuration(root_path, relay_urls, options.into())?;
    *live = Some(m.clone());
    Ok(Marmot::from(m))
}
