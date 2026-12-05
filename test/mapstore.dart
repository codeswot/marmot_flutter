import 'package:marmot_flutter/marmot_flutter.dart';
import 'dart:async';

enum Mode { ok, throwRaw, throwBadToString, hang }

class MapStore implements MarmotSecretStore {
  final secrets = <String, String>{};
  final calls = <String>[];
  Mode loadMode = Mode.ok;

  @override
  Future<bool> hasSecretForLabel(String label) async => secrets.containsKey(label);
  @override
  Future<bool> hasSecretForAccountId(String id) async => secrets.containsKey(id);
  @override
  Future<void> writeSecret(String label, String id, String hex) async {
    calls.add('write');
    secrets[label] = hex;
    secrets[id] = hex;
  }

  @override
  Future<String?> loadSecret(String label, String id) async {
    calls.add('load');
    switch (loadMode) {
      case Mode.hang:
        return Completer<String?>().future;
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
