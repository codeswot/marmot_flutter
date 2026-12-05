pub mod callbacks;
pub mod runtime;
#[rustfmt::skip]
#[allow(clippy::all)]
pub mod generated;
pub mod android;
pub mod executor;
use flutter_rust_bridge::frb;

// Upstream installs no logger and no panic hook, so neither do we.
#[frb(init)]
pub fn init_app() {}
