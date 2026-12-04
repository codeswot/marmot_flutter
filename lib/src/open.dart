import 'dart:ffi' show NativePort;
import 'dart:isolate';

import 'rust/api/android.dart';
import 'rust/api/generated/objects.dart';
import 'rust/api/generated/types.dart';
import 'rust/api/runtime.dart';

// One per isolate. Rust probes it to tell a live owner from a dead one (hot restart, exited
// isolate), so it must exist as long as the isolate does, but must not keep the isolate running.
final RawReceivePort _owner = RawReceivePort((_) {}, 'marmot_flutter owner')..keepIsolateAlive = false;

/// Opens (or, after a hot restart, replaces) the Marmot app at [rootPath]; reached as
/// `Marmot.open`, the documented entry point. `await RustLib.init()` must have run first.
Future<Marmot> openMarmotRuntime({
  required String rootPath,
  required List<String> relayUrls,
  required MarmotOptions options,
}) async {
  final bool androidReady;
  try {
    androidReady = androidContextReady();
  } on Error catch (e) {
    // frb's `late` api field: the one error an uninitialised RustLib raises.
    if (!e.toString().contains('has not been initialized')) rethrow;
    throw StateError('marmot_flutter: call `await RustLib.init()` before Marmot.open');
  }
  if (!androidReady) {
    throw StateError('marmot_flutter: Android context not initialised; is the plugin registered?');
  }
  return openMarmot(
    rootPath: rootPath,
    relayUrls: relayUrls,
    options: options,
    ownerPort: _owner.sendPort.nativePort,
  );
}
