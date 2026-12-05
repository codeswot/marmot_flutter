package com.codeswot.marmot_flutter

import android.content.pm.ApplicationInfo
import io.crates.keyring.Keyring
import io.flutter.embedding.engine.plugins.FlutterPlugin
import java.io.File

/** Hands the application Context to the native keyring before Dart can open a runtime. */
class MarmotFlutterPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        val ctx = binding.applicationContext
        // Test hook: a debuggable app skips the call when files/MARMOT_SKIP_ANDROID_HOOK exists
        // (create it with `adb shell run-as <pkg> touch files/MARMOT_SKIP_ANDROID_HOOK`). Release
        // builds are not debuggable, so the file is never consulted there.
        val debuggable = ctx.applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE != 0
        if (debuggable && File(ctx.filesDir, "MARMOT_SKIP_ANDROID_HOOK").exists()) return
        // Keyring's native side keeps one global ref per process; repeat calls are no-ops there.
        Keyring.initializeNdkContext(ctx)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}
