import 'dart:ffi' show NativePort;
import 'dart:isolate';

import 'rust/api/android.dart';
import 'rust/api/generated/objects.dart';
import 'rust/api/generated/types.dart';
import 'rust/api/runtime.dart';
import 'rust/frb_generated.dart';

// One per isolate. Rust probes it to tell a live owner from a dead one (hot restart, exited
// isolate), so it must exist as long as the isolate does, but must not keep the isolate running.
final RawReceivePort _owner = RawReceivePort((_) {}, 'marmot_dart owner')..keepIsolateAlive = false;

Future<void>? _loading;

/// Loads the native library unless the app already called `RustLib.init()`.
Future<void> _initRustLib() async {
  // ignore: invalid_use_of_internal_member
  if (RustLib.instance.initialized) return;
  try {
    await (_loading ??= RustLib.init());
  } catch (_) {
    _loading = null;
    rethrow;
  }
}

/// Opens (or, after a hot restart, replaces) the Marmot app at [rootPath]. Also reachable as
/// `Marmot.open`, the documented entry point.
Future<Marmot> openMarmotRuntime({
  required String rootPath,
  required List<String> relayUrls,
  required MarmotOptions options,
}) async {
  await _initRustLib();
  if (!androidContextReady()) {
    throw StateError('marmot_dart: Android context not initialised; is the plugin registered?');
  }
  return openMarmot(
    rootPath: rootPath,
    relayUrls: relayUrls,
    options: options,
    ownerPort: _owner.sendPort.nativePort,
  );
}
