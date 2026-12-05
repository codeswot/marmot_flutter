package com.codeswot.marmot_flutter

import io.crates.keyring.Keyring
import io.flutter.embedding.engine.plugins.FlutterPlugin

/** Hands the application Context to the native keyring before Dart can open a runtime. */
class MarmotFlutterPlugin : FlutterPlugin {
    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        val ctx = binding.applicationContext
        // Keyring's native side keeps one global ref per process; repeat calls are no-ops there.
        Keyring.initializeNdkContext(ctx)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {}
}
