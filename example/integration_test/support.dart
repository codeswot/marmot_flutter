import 'package:marmot_flutter/marmot_flutter.dart';

/// Test-only plaintext storage keyed by account id, like upstream's MemorySecretStore.
class MemoryStore implements MarmotSecretStore {
  final _credentials = <String, ({String label, String secret})>{};

  @override
  Future<bool> hasSecretForLabel(String label) async =>
      _credentials.values.any((c) => c.label == label);
  @override
  Future<bool> hasSecretForAccountId(String accountIdHex) async =>
      _credentials.containsKey(accountIdHex);
  @override
  Future<void> writeSecret(
    String label,
    String accountIdHex,
    String secretKeyHex,
  ) async => _credentials[accountIdHex] = (label: label, secret: secretKeyHex);
  @override
  Future<String?> loadSecret(String label, String accountIdHex) async {
    final c = _credentials[accountIdHex];
    return c != null && c.label == label ? c.secret : null;
  }

  @override
  Future<void> removeSecret(String label, String accountIdHex) async =>
      _credentials.remove(accountIdHex);
}
