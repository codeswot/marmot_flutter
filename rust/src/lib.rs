// `metadata-only` drops the bridge so bridgegen can read upstream's metadata even when the
// generated code no longer compiles (an upstream bump): see `just generate`.
#[cfg(not(feature = "metadata-only"))]
pub mod api;
#[cfg(not(feature = "metadata-only"))]
#[rustfmt::skip]
#[allow(clippy::all)]
mod frb_generated;
// Keeps upstream linked so its UNIFFI_META_* symbols survive in the host library bridgegen reads.
pub use upstream;
