/// Typed host callbacks. The generated bridge speaks [CallbackResult] on the wire; these wrap
/// plain Dart interfaces so an app implements normal `Future<bool>` / `Future<String?>` methods.
///
/// Every closure catches every throwable and answers [CallbackResult.failed]: a raw Dart
/// exception that reaches Rust is lost (and can kill the app on Linux desktop).
///
/// A store or signer passed to Rust is moved: build one per `openMarmot` call.
/// Rust waits at most 10 seconds for each answer.
library;

import 'dart:async';

import 'rust/api/callbacks.dart';

/// Mirror of upstream's `SecretStore`: host-owned account secret storage.
abstract class MarmotSecretStore {
  Future<bool> hasSecretForLabel(String label);
  Future<bool> hasSecretForAccountId(String accountIdHex);
  Future<void> writeSecret(String label, String accountIdHex, String secretKeyHex);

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

Future<CallbackResult> _value(FutureOr<String> Function() body) => _guard(() async => CallbackResult.ok(value: await body()));

Future<CallbackResult> _done(FutureOr<void> Function() body) => _guard(() async {
      await body();
      return const CallbackResult.ok(value: '');
    });

/// Builds the opaque store for `MarmotOptions.secretStore`.
Future<DartSecretStore> buildSecretStore(MarmotSecretStore s) => DartSecretStore.newInstance(
      hasSecretForLabel: (label) => _value(() async => '${await s.hasSecretForLabel(label)}'),
      hasSecretForAccountId: (id) => _value(() async => '${await s.hasSecretForAccountId(id)}'),
      writeSecret: (label, id, hex) => _done(() => s.writeSecret(label, id, hex)),
      loadSecret: (label, id) => _guard(() async {
        final v = await s.loadSecret(label, id);
        return v == null ? const CallbackResult.missing() : CallbackResult.ok(value: v);
      }),
      removeSecret: (label, id) => _done(() => s.removeSecret(label, id)),
    );

/// Builds the opaque signer for `loginExternalSigner`.
Future<DartExternalAccountSigner> buildExternalSigner(MarmotExternalSigner s) => DartExternalAccountSigner.newInstance(
      publicKey: () => _value(s.publicKey),
      signEvent: (json) => _value(() => s.signEvent(json)),
      nip04Encrypt: (pk, c) => _value(() => s.nip04Encrypt(pk, c)),
      nip04Decrypt: (pk, c) => _value(() => s.nip04Decrypt(pk, c)),
      nip44Encrypt: (pk, c) => _value(() => s.nip44Encrypt(pk, c)),
      nip44Decrypt: (pk, p) => _value(() => s.nip44Decrypt(pk, p)),
    );
