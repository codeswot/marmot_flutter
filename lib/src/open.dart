import 'dart:ffi' show NativePort;
import 'dart:isolate';

import 'rust/api/generated/objects.dart';
import 'rust/api/generated/types.dart';
import 'rust/api/runtime.dart';

// One per isolate. Rust probes it to tell a live owner from a dead one (hot restart, exited
// isolate), so it must exist as long as the isolate does, but must not keep the isolate running.
final RawReceivePort _owner = RawReceivePort((_) {}, 'marmot_dart owner')..keepIsolateAlive = false;

/// Opens (or, after a hot restart, replaces) the Marmot app at [rootPath].
Future<Marmot> openMarmotRuntime({
  required String rootPath,
  required List<String> relayUrls,
  required MarmotOptions options,
}) => openMarmot(
      rootPath: rootPath,
      relayUrls: relayUrls,
      options: options,
      ownerPort: _owner.sendPort.nativePort,
    );
