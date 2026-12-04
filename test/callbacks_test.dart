// Secret-store callbacks against the host debug library (MARMOT_LIB) and a local relay
// (MARMOT_TEST_RELAY, started by `just test`).
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_dart/marmot_dart.dart';
import 'package:marmot_dart/src/rust/api/generated/functions.dart';
import 'package:marmot_dart/src/rust/api/generated/objects.dart';
import 'package:marmot_dart/src/rust/api/generated/types.dart';
import 'package:marmot_dart/src/open.dart';
import 'mapstore.dart';

void main() {
  late String relay;
  final roots = <Directory>[];

  Future<Marmot> open(MapStore store) async {
    final dir = Directory.systemTemp.createTempSync('marmot_cb');
    roots.add(dir);
    return openMarmotRuntime(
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

  test('secret_store_throwable_with_throwing_toString_becomes_error', () async {
    final store = MapStore();
    final m = await open(store);
    final acct = await create(m);
    store.loadMode = Mode.throwBadToString;
    await expectLater(m.revealNsec(accountRef: acct.accountIdHex), throwsA(isA<MarmotKitError_KeystoreUnavailable>()));
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('external_signer_throw_becomes_rejected', () async {
    final m = await open(MapStore());
    final signer = await buildExternalSigner(_ThrowingSigner());
    await expectLater(
      m.loginExternalSigner(
        publicKey: '0' * 64,
        signer: signer,
        defaultRelays: [relay],
        bootstrapRelays: [relay],
        inboxRelays: [relay],
      ),
      throwsA(isA<MarmotKitError_ExternalSignerRejected>()),
    );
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

class _ThrowingSigner implements MarmotExternalSigner {
  @override
  Future<String> publicKey() async => throw StateError('no key');
  @override
  Future<String> signEvent(String unsignedEventJson) async => throw StateError('no');
  @override
  Future<String> nip04Encrypt(String publicKey, String content) async => throw StateError('no');
  @override
  Future<String> nip04Decrypt(String publicKey, String encryptedContent) async => throw StateError('no');
  @override
  Future<String> nip44Encrypt(String publicKey, String content) async => throw StateError('no');
  @override
  Future<String> nip44Decrypt(String publicKey, String payload) async => throw StateError('no');
}
