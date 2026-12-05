use flutter_rust_bridge::frb;

/// Whether the Android keyring Context was handed over (always true elsewhere).
// Written by hand, not generated: it touches no upstream code.
#[frb(sync)]
pub fn android_context_ready() -> bool {
    #[cfg(target_os = "android")]
    {
        // ndk_context panics while uninitialised; the Kotlin hook sets it once per process.
        std::panic::catch_unwind(|| ndk_context::android_context().context().is_null())
            .map_or(false, |null| !null)
    }
    #[cfg(not(target_os = "android"))]
    true
}
