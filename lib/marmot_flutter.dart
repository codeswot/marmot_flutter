/// End-to-end encrypted group messaging for Flutter, built on the Marmot
/// protocol (MLS over Nostr) via marmot-uniffi.
library;

export 'src/callbacks.dart' show SecretStore, ExternalAccountSignerFfi;
export 'src/generated/watch.g.dart';
export 'src/rust/api/callbacks.dart'
    show DartSecretStore, DartExternalAccountSigner;
export 'src/rust/api/generated/functions.dart';
export 'src/rust/api/generated/objects.dart';
export 'src/rust/api/generated/types.dart';
export 'src/rust/frb_generated.dart' show RustLib;
