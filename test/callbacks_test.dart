// Secret-store callbacks against the host debug library (MARMOT_LIB) and a local relay
// (MARMOT_TEST_RELAY, started by `just test`).
import 'dart:async';
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_dart/marmot_dart.dart';
import 'package:marmot_dart/src/rust/api/generated/functions.dart';
import 'package:marmot_dart/src/rust/api/generated/objects.dart';
import 'package:marmot_dart/src/rust/api/generated/types.dart';
import 'package:marmot_dart/src/rust/api/runtime.dart';

enum Mode { ok, throwRaw, hang }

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

void main() {
  late String relay;
  final roots = <Directory>[];

  Future<Marmot> open(MapStore store) async {
    final dir = Directory.systemTemp.createTempSync('marmot_cb');
    roots.add(dir);
    return openMarmot(
      rootPath: dir.path,
      relayUrls: [relay],
      options: MarmotOptions(
        relayPolicy: RelayPolicyFfi.allowLoopback,
        deployment: await marmotDeploymentNeutral(),
        secretStore: await buildSecretStore(store),
      ),
    );
  }

  Future<AccountSummaryFfi> create(Marmot m) =>
      m.createIdentity(defaultRelays: [relay], bootstrapRelays: [relay], inboxRelays: [relay]);

  setUpAll(() async {
    final lib = Platform.environment['MARMOT_LIB'];
    relay = Platform.environment['MARMOT_TEST_RELAY'] ?? '';
    if (lib == null || relay.isEmpty) fail('set MARMOT_LIB and MARMOT_TEST_RELAY (use `just test`)');
    await RustLib.init(externalLibrary: ExternalLibrary.open(lib));
  });
  tearDown(() {
    for (final d in roots) {
      d.deleteSync(recursive: true);
    }
    roots.clear();
  });

  test('secret_store_roundtrip', () async {
    final store = MapStore();
    final m = await open(store);
    final acct = await create(m);
    expect(store.calls.where((c) => c == 'write'), hasLength(1));
    final nsec = await m.revealNsec(accountRef: acct.accountIdHex);
    expect(nsec, startsWith('nsec1'));
    expect(store.calls, contains('load'));
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('secret_store_throw_becomes_error', () async {
    final store = MapStore();
    final m = await open(store);
    final acct = await create(m);
    store.loadMode = Mode.throwRaw;
    await expectLater(m.revealNsec(accountRef: acct.accountIdHex), throwsA(isA<MarmotKitError_KeystoreUnavailable>()));
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('secret_store_hang_times_out_without_blocking_other_root', () async {
    final store = MapStore();
    final m = await open(store);
    final acct = await create(m);
    store.loadMode = Mode.hang;
    final hung = m.revealNsec(accountRef: acct.accountIdHex).then<Object?>((_) => null, onError: (Object e) => e);

    final m2 = await open(MapStore());
    final sw = Stopwatch()..start();
    await create(m2);
    expect(sw.elapsed, lessThan(const Duration(seconds: 8)), reason: 'other root must not wait for the hung store');

    expect(await hung, isA<MarmotKitError_KeystoreUnavailable>());
    await m.shutdownAndClose();
    await m2.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));
}
