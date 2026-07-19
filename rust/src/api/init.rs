use crate::api::error::MarmotError;
use crate::state::{self, StorageConfig};

#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_default_user_utils();
}

pub enum MarmotLogLevel {
    Off,
    Error,
    Warn,
    Info,
    Debug,
    Trace,
}

/// Adjust native log verbosity at runtime. Logging defaults to `Trace`;
/// apps that don't want per-message MLS trace output (openmls logs every
/// KDF expand) should lower this right after init.
pub fn set_log_level(level: MarmotLogLevel) {
    let filter = match level {
        MarmotLogLevel::Off => log::LevelFilter::Off,
        MarmotLogLevel::Error => log::LevelFilter::Error,
        MarmotLogLevel::Warn => log::LevelFilter::Warn,
        MarmotLogLevel::Info => log::LevelFilter::Info,
        MarmotLogLevel::Debug => log::LevelFilter::Debug,
        MarmotLogLevel::Trace => log::LevelFilter::Trace,
    };
    log::set_max_level(filter);
}

pub fn init_keyring_store() -> Result<(), MarmotError> {
    state::init_keyring_store()
}

pub fn init_mdk(db_path: String, storage: StorageConfig) -> Result<(), MarmotError> {
    state::initialise(db_path, storage)
}

pub fn remove_session(db_path: String) {
    state::remove_session(&db_path);
}
