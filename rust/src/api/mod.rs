pub mod callbacks;
pub mod runtime;
pub mod generated;
pub mod executor;
pub mod android;
use flutter_rust_bridge::frb;

#[frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_default_user_utils();
}
