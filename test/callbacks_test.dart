// Secret-store callbacks against the host debug library (MARMOT_LIB) and a local relay
// (MARMOT_TEST_RELAY, started by `just test`).
import 'dart:async';
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'mapstore.dart';

void main() {
  late String relay;
  final roots = <Directory>[];

  Future<Marmot> open(MapStore store) async {
    final dir = Directory.systemTemp.createTempSync('marmot_cb');
    roots.add(dir);
    return Marmot.newWithConfiguration(
      rootPath: dir.path,
      relayUrls: [relay],
      options: MarmotOptions(
        relayPolicy: RelayPolicyFfi.allowLoopback,
        deployment: marmotDeploymentNeutral(),
        secretStore: await buildSecretStore(store),
      ),
    );
  }

  Future<AccountSummaryFfi> create(Marmot m) => m.createIdentity(
    defaultRelays: [relay],
    bootstrapRelays: [relay],
    inboxRelays: [relay],
  );

  setUpAll(() async {
    final lib = Platform.environment['MARMOT_LIB'];
    relay = Platform.environment['MARMOT_TEST_RELAY'] ?? '';
    if (lib == null || relay.isEmpty) {
      fail('set MARMOT_LIB and MARMOT_TEST_RELAY (use `just test`)');
    }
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
    await expectLater(
      m.revealNsec(accountRef: acct.accountIdHex),
      throwsA(isA<MarmotKitError_KeystoreUnavailable>()),
    );
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('secret_store_throwable_with_throwing_toString_becomes_error', () async {
    final store = MapStore();
    final m = await open(store);
    final acct = await create(m);
    store.loadMode = Mode.throwBadToString;
    await expectLater(
      m.revealNsec(accountRef: acct.accountIdHex),
      throwsA(isA<MarmotKitError_KeystoreUnavailable>()),
    );
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));

  // Logs in with a signer whose publicKey() runs [publicKey]; returns the error, or null.
  Future<Object?> loginWith(Future<String> Function() publicKey) async {
    final m = await open(MapStore());
    final signer = await buildExternalSigner(FnSigner(publicKey));
    final error = await m
        .loginExternalSigner(
          publicKey: '0' * 64,
          signer: signer,
          defaultRelays: [relay],
          bootstrapRelays: [relay],
          inboxRelays: [relay],
        )
        .then<Object?>((_) => null, onError: (Object e) => e);
    await m.shutdownAndClose();
    return error;
  }

  test('external_signer_rejection_is_rejected', () async {
    final error = await loginWith(
      () async => throw const MarmotKitError.externalSignerRejected(),
    );
    expect(error, isA<MarmotKitError_ExternalSignerRejected>());
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('external_signer_failure_keeps_its_message', () async {
    final error = await loginWith(
      () async => throw StateError('amber not installed'),
    );
    expect(error, isA<MarmotKitError>());
    expect(error, isNot(isA<MarmotKitError_ExternalSignerRejected>()));
    expect(error.toString(), contains('amber not installed'));
    expect(error.toString(), isNot(contains('#0 ')));
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('external_signer_waits_past_ten_seconds', () async {
    final sw = Stopwatch()..start();
    final error = await loginWith(() async {
      await Future<void>.delayed(const Duration(seconds: 12));
      throw const MarmotKitError.externalSignerRejected();
    });
    expect(error, isA<MarmotKitError_ExternalSignerRejected>());
    expect(sw.elapsed, greaterThanOrEqualTo(const Duration(seconds: 12)));
  }, timeout: const Timeout(Duration(minutes: 1)));

  test('secret_store_waits_past_ten_seconds', () async {
    final store = MapStore();
    final m = await open(store);
    final acct = await create(m);
    store.loadGate = Future<void>.delayed(const Duration(seconds: 12));
    expect(
      await m.revealNsec(accountRef: acct.accountIdHex),
      startsWith('nsec1'),
    );
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 1)));

  test('secret_store_hang_does_not_block_other_root', () async {
    final store = MapStore();
    final m = await open(store);
    final acct = await create(m);
    final gate = Completer<void>();
    store.loadGate = gate.future;
    final pending = m.revealNsec(accountRef: acct.accountIdHex);

    final m2 = await open(MapStore());
    final sw = Stopwatch()..start();
    await create(m2);
    expect(
      sw.elapsed,
      lessThan(const Duration(seconds: 8)),
      reason: 'other root must not wait for the hung store',
    );

    gate.complete();
    expect(await pending, startsWith('nsec1'));
    await m.shutdownAndClose();
    await m2.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));
}
