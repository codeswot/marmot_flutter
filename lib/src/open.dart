import 'dart:ffi' show NativePort;
import 'dart:isolate';

import 'rust/api/android.dart';
import 'rust/api/generated/objects.dart';

// One per isolate. Rust probes it to tell a live owner from a dead one (hot restart, exited
// isolate), so it must exist as long as the isolate does, but must not keep the isolate running.
final RawReceivePort _owner = RawReceivePort((_) {}, 'marmot_flutter owner')
  ..keepIsolateAlive = false;

/// Native port of this isolate's owner port, passed to Rust with every callback object.
int get ownerNativePort => _owner.sendPort.nativePort;

/// Runs one of the `Marmot` constructors ([api] names it) with this isolate's owner port, so Rust
/// can replace an instance a hot restart left behind. `await RustLib.init()` must have run first.
Future<Marmot> registered(
  String api,
  Future<Marmot> Function(int ownerPort) construct,
) async {
  // Before `RustLib.init()`, frb's own StateError tells the caller to `await RustLib.init()`.
  if (!androidContextReady()) {
    throw StateError(
      'marmot_flutter: Android context not initialised for $api; is the plugin registered?',
    );
  }
  return construct(ownerNativePort);
}
