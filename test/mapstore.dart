import 'package:marmot_flutter/marmot_flutter.dart';

enum Mode { ok, throwRaw, throwBadToString }

class MapStore implements MarmotSecretStore {
  final secrets = <String, String>{};
  final calls = <String>[];
  Mode loadMode = Mode.ok;

  /// When set, `loadSecret` waits for it before answering.
  Future<void>? loadGate;

  @override
  Future<bool> hasSecretForLabel(String label) async =>
      secrets.containsKey(label);
  @override
  Future<bool> hasSecretForAccountId(String id) async =>
      secrets.containsKey(id);
  @override
  Future<void> writeSecret(String label, String id, String hex) async {
    calls.add('write');
    secrets[label] = hex;
    secrets[id] = hex;
  }

  @override
  Future<String?> loadSecret(String label, String id) async {
    calls.add('load');
    await loadGate;
    switch (loadMode) {
      case Mode.throwRaw:
        throw StateError('raw throw from Dart');
      case Mode.throwBadToString:
        throw _BadToString();
      case Mode.ok:
        return secrets[id] ?? secrets[label];
    }
  }

  @override
  Future<void> removeSecret(String label, String id) async {
    secrets.remove(label);
    secrets.remove(id);
  }
}

class _BadToString {
  @override
  String toString() => throw StateError('toString throws');
}

/// Signer whose `publicKey` runs [onPublicKey]; every other call throws.
class FnSigner implements MarmotExternalSigner {
  FnSigner(this.onPublicKey);
  final Future<String> Function() onPublicKey;

  @override
  Future<String> publicKey() => onPublicKey();
  @override
  Future<String> signEvent(String unsignedEventJson) async =>
      throw StateError('no');
  @override
  Future<String> nip04Encrypt(String publicKey, String content) async =>
      throw StateError('no');
  @override
  Future<String> nip04Decrypt(
    String publicKey,
    String encryptedContent,
  ) async => throw StateError('no');
  @override
  Future<String> nip44Encrypt(String publicKey, String content) async =>
      throw StateError('no');
  @override
  Future<String> nip44Decrypt(String publicKey, String payload) async =>
      throw StateError('no');
}
