/// Typed host callbacks. The generated bridge speaks [CallbackResult] on the wire; these wrap
/// plain Dart interfaces so an app implements normal `Future<bool>` / `Future<String?>` methods.
///
/// Every closure catches every throwable and answers [CallbackResult.failed]: a raw Dart
/// exception that reaches Rust is lost (and can kill the app on Linux desktop). A signer that
/// throws `MarmotKitError.externalSignerRejected()` (a user cancel) answers
/// [CallbackResult.missing], which Rust reports as that same error.
///
/// A store or signer passed to Rust is moved: build one per `Marmot.open` call.
/// Rust waits as long as each answer takes, unless the isolate that built it dies.
library;

import 'dart:async';

import 'open.dart' show ownerNativePort;
import 'rust/api/callbacks.dart';
import 'rust/api/generated/types.dart';

/// Mirror of upstream's `SecretStore`: host-owned account secret storage.
abstract class MarmotSecretStore {
  Future<bool> hasSecretForLabel(String label);
  Future<bool> hasSecretForAccountId(String accountIdHex);
  Future<void> writeSecret(
    String label,
    String accountIdHex,
    String secretKeyHex,
  );

  /// Returns null when there is no such secret.
  Future<String?> loadSecret(String label, String accountIdHex);
  Future<void> removeSecret(String label, String accountIdHex);
}

/// Mirror of upstream's `ExternalAccountSignerFfi`.
abstract class MarmotExternalSigner {
  Future<String> publicKey();
  Future<String> signEvent(String unsignedEventJson);
  Future<String> nip04Encrypt(String publicKey, String content);
  Future<String> nip04Decrypt(String publicKey, String encryptedContent);
  Future<String> nip44Encrypt(String publicKey, String content);
  Future<String> nip44Decrypt(String publicKey, String payload);
}

Future<CallbackResult> _guard(FutureOr<CallbackResult> Function() body) async {
  try {
    return await body();
  } catch (e, st) {
    return CallbackResult.failed(message: _describe(e, st));
  }
}

// Building the message runs user code (toString), which can throw too.
String _describe(Object e, StackTrace st) {
  try {
    return '$e\n$st';
  } catch (_) {
    try {
      return '${e.runtimeType}';
    } catch (_) {
      return 'unprintable error';
    }
  }
}

Future<CallbackResult> _value(FutureOr<String> Function() body) =>
    _guard(() async => CallbackResult.ok(value: await body()));

Future<CallbackResult> _done(FutureOr<void> Function() body) =>
    _guard(() async {
      await body();
      return const CallbackResult.ok(value: '');
    });

// Signer only: `missing` from the store's `loadSecret` means "no secret", not a cancel.
Future<CallbackResult> _signed(FutureOr<String> Function() body) =>
    _guard(() async {
      try {
        return CallbackResult.ok(value: await body());
      } on MarmotKitError_ExternalSignerRejected {
        return const CallbackResult.missing();
      }
    });

/// Builds the opaque store for `MarmotOptions.secretStore`.
Future<DartSecretStore> buildSecretStore(MarmotSecretStore s) =>
    DartSecretStore.newInstance(
      hasSecretForLabel: (label) =>
          _value(() async => '${await s.hasSecretForLabel(label)}'),
      hasSecretForAccountId: (id) =>
          _value(() async => '${await s.hasSecretForAccountId(id)}'),
      writeSecret: (label, id, hex) =>
          _done(() => s.writeSecret(label, id, hex)),
      loadSecret: (label, id) => _guard(() async {
        final v = await s.loadSecret(label, id);
        return v == null
            ? const CallbackResult.missing()
            : CallbackResult.ok(value: v);
      }),
      removeSecret: (label, id) => _done(() => s.removeSecret(label, id)),
      ownerPort: ownerNativePort,
    );

/// Builds the opaque signer for `loginExternalSigner`.
Future<DartExternalAccountSigner> buildExternalSigner(MarmotExternalSigner s) =>
    DartExternalAccountSigner.newInstance(
      publicKey: () => _signed(s.publicKey),
      signEvent: (json) => _signed(() => s.signEvent(json)),
      nip04Encrypt: (pk, c) => _signed(() => s.nip04Encrypt(pk, c)),
      nip04Decrypt: (pk, c) => _signed(() => s.nip04Decrypt(pk, c)),
      nip44Encrypt: (pk, c) => _signed(() => s.nip44Encrypt(pk, c)),
      nip44Decrypt: (pk, p) => _signed(() => s.nip44Decrypt(pk, p)),
      ownerPort: ownerNativePort,
    );
