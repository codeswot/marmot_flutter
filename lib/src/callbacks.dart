/// Upstream's host callbacks. Implement [SecretStore] or [ExternalAccountSignerFfi], wrap it once
/// with `DartSecretStore.of` or `DartExternalAccountSigner.of`, and pass that handle to every call
/// that takes it.
///
/// A [MarmotKitError] a callback throws reaches upstream unchanged. Anything else reaches it as its
/// text (`'$e'`): `KeystoreUnavailable` from a store, `Runtime` from a signer. Nothing a callback
/// throws reaches Rust raw, where it would be lost (and can kill the app on Linux desktop).
/// Rust waits as long as each answer takes, unless the isolate that built the handle dies.
library;

import 'dart:async';

import 'open.dart' show ownerNativePort;
import 'rust/api/callbacks.dart';
import 'rust/api/generated/types.dart';

/// Foreign-implemented storage for account signing keys.
///
/// Calls can overlap: the runtime may call again before an earlier call has
/// returned, and one handle can serve several roots at once.
///
/// This is a storage boundary, not a security boundary. The plaintext
/// secret-key hex crosses it in both directions; whatever protection the
/// key gets (encryption, an OS keystore, a password-derived seal) is the
/// implementation's responsibility.
abstract interface class SecretStore {
  /// Whether a credential is stored under `label`.
  Future<bool> hasSecretForLabel(String label);

  /// Whether a credential is stored under `accountIdHex`. Stores that
  /// key one credential per label report `false`.
  Future<bool> hasSecretForAccountId(String accountIdHex);

  /// Persist `secretKeyHex` for this account, replacing any existing
  /// credential.
  Future<void> writeSecret(
    String label,
    String accountIdHex,
    String secretKeyHex,
  );

  /// Return the stored secret-key hex, or throw
  /// `MarmotKitError.secretNotFound` when this account has no credential.
  Future<String> loadSecret(String label, String accountIdHex);

  /// Remove this account's credential. Removing a missing credential
  /// succeeds.
  Future<void> removeSecret(String label, String accountIdHex);
}

/// An external account signer (Amber, NIP-55). Throw
/// `MarmotKitError.externalSignerRejected()` when the user cancels.
///
/// Calls can overlap: the runtime may call again before an earlier call has
/// returned.
abstract interface class ExternalAccountSignerFfi {
  /// Return the signer account public key as hex or npub.
  Future<String> publicKey();

  /// Sign a serialized unsigned Nostr event and return the signed event JSON.
  ///
  /// MDK uses this for normal Nostr publishing, relay auth, push ownership,
  /// Blossom upload auth, and account identity proofs.
  Future<String> signEvent(String unsignedEventJson);

  /// NIP-04 encrypt/decrypt support for legacy Nostr surfaces.
  ///
  /// Current MDK protocol flows do not require NIP-04. Clients that cannot
  /// support it should return a clear unsupported signer error.
  Future<String> nip04Encrypt(String publicKey, String content);
  Future<String> nip04Decrypt(String publicKey, String encryptedContent);

  /// NIP-44 encrypt/decrypt support for gift-wrap and encrypted app data.
  Future<String> nip44Encrypt(String publicKey, String content);
  Future<String> nip44Decrypt(String publicKey, String payload);
}

Future<CallbackResult> _answer(FutureOr<CallbackResult> Function() body) async {
  try {
    return await body();
  } on MarmotKitError catch (e) {
    return CallbackResult.err(error: e);
  } catch (e) {
    return CallbackResult.failed(message: _describe(e));
  }
}

// Building the message runs user code (toString), which can throw too.
String _describe(Object e) {
  try {
    return '$e';
  } catch (_) {
    try {
      return '${e.runtimeType}';
    } catch (_) {
      return 'unprintable error';
    }
  }
}

Future<CallbackResult> _bool(Future<bool> Function() body) =>
    _answer(() async => CallbackResult.bool(await body()));

Future<CallbackResult> _text(Future<String> Function() body) =>
    _answer(() async => CallbackResult.text(await body()));

Future<CallbackResult> _unit(Future<void> Function() body) => _answer(() async {
  await body();
  return const CallbackResult.unit();
});

/// `DartSecretStore.of`.
DartSecretStore secretStoreHandle(SecretStore s) => dartSecretStoreNew(
  hasSecretForLabel: (label) => _bool(() => s.hasSecretForLabel(label)),
  hasSecretForAccountId: (id) => _bool(() => s.hasSecretForAccountId(id)),
  writeSecret: (label, id, hex) => _unit(() => s.writeSecret(label, id, hex)),
  loadSecret: (label, id) => _text(() => s.loadSecret(label, id)),
  removeSecret: (label, id) => _unit(() => s.removeSecret(label, id)),
  ownerPort: ownerNativePort,
);

/// `DartExternalAccountSigner.of`.
DartExternalAccountSigner externalSignerHandle(ExternalAccountSignerFfi s) =>
    dartExternalAccountSignerNew(
      publicKey: () => _text(s.publicKey),
      signEvent: (json) => _text(() => s.signEvent(json)),
      nip04Encrypt: (pk, c) => _text(() => s.nip04Encrypt(pk, c)),
      nip04Decrypt: (pk, c) => _text(() => s.nip04Decrypt(pk, c)),
      nip44Encrypt: (pk, c) => _text(() => s.nip44Encrypt(pk, c)),
      nip44Decrypt: (pk, p) => _text(() => s.nip44Decrypt(pk, p)),
      ownerPort: ownerNativePort,
    );
