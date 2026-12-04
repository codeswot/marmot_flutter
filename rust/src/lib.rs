pub mod api;
mod frb_generated;
// Keeps upstream linked so its UNIFFI_META_* symbols survive in the host library bridgegen reads.
pub use upstream;
