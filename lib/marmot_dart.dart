/// End-to-end encrypted group messaging for Flutter, built on the Marmot
/// protocol (MLS over Nostr) via marmot-uniffi.
library;

export 'src/callbacks.dart';
export 'src/generated/watch.g.dart';
// `Marmot.open` is the entry point; generated `openMarmot` (runtime.dart, unexported) takes the
// internal owner port.
export 'src/open.dart' show openMarmotRuntime;
export 'src/rust/api/callbacks.dart';
export 'src/rust/api/generated/functions.dart';
export 'src/rust/api/generated/objects.dart';
export 'src/rust/api/generated/types.dart';
export 'src/rust/frb_generated.dart' show RustLib;
