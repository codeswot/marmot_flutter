pub mod callbacks;
pub mod runtime;
pub mod generated;
pub mod executor;
pub mod android;
use flutter_rust_bridge::frb;

// Upstream installs no logger and no panic hook, so neither do we.
#[frb(init)]
pub fn init_app() {}
