// Secret-store and signer callbacks against the host debug library (MARMOT_LIB) and a local relay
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

  Directory newRoot() {
    final dir = Directory.systemTemp.createTempSync('marmot_cb');
    roots.add(dir);
    return dir;
  }

  Future<Marmot> open(DartSecretStore store, [Directory? root]) =>
      Marmot.newWithConfiguration(
        rootPath: (root ?? newRoot()).path,
        relayUrls: [relay],
        options: MarmotOptions(
          relayPolicy: RelayPolicyFfi.allowLoopback,
          deployment: marmotDeploymentNeutral(),
          secretStore: store,
        ),
      );

  Future<AccountSummaryFfi> create(Marmot m) => m.createIdentity(
    defaultRelays: [relay],
    bootstrapRelays: [relay],
    inboxRelays: [relay],
  );

  // Opens a root on [store], creates an account, then makes loadSecret throw [e]; returns
  // revealNsec's error.
  Future<Object?> revealWhenLoadThrows(Object e) async {
    final store = MapStore();
    final m = await open(DartSecretStore.of(store));
    final acct = await create(m);
    store.loadThrows = e;
    final error = await m
        .revealNsec(accountRef: acct.accountIdHex)
        .then<Object?>((_) => null, onError: (Object e) => e);
    await m.shutdownAndClose();
    return error;
  }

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
    final m = await open(DartSecretStore.of(store));
    final acct = await create(m);
    expect(store.calls.where((c) => c == 'write'), hasLength(1));
    final nsec = await m.revealNsec(accountRef: acct.accountIdHex);
    expect(nsec, startsWith('nsec1'));
    expect(store.calls, contains('load'));
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('copyWith_changes_only_the_named_field', () {
    final base = marmotDeploymentWhiteNoise();
    final copy = base.copyWith(keychainService: 'com.example.app');
    expect(copy.keychainService, 'com.example.app');
    expect(copy.copyWith(keychainService: base.keychainService), base);
    expect(copy.relayEventLimits, base.relayEventLimits);
    expect(copy.recoveryOperatedRelays, base.recoveryOperatedRelays);
    expect(base.keychainService, isNot('com.example.app'));
  });

  test('options_copyWith_keeps_the_store_handle_usable', () async {
    final handle = DartSecretStore.of(MapStore());
    final options = MarmotOptions(
      relayPolicy: RelayPolicyFfi.allowLoopback,
      deployment: marmotDeploymentNeutral(),
      secretStore: handle,
    );
    final copy = options.copyWith(clientName: 'copy');
    expect(copy.secretStore, same(handle));
    expect(handle.isDisposed, isFalse);
    final m = await Marmot.newWithConfiguration(
      rootPath: newRoot().path,
      relayUrls: [relay],
      options: copy,
    );
    final acct = await create(m);
    expect(
      await m.revealNsec(accountRef: acct.accountIdHex),
      startsWith('nsec1'),
    );
    await m.shutdownAndClose();
    expect(handle.isDisposed, isFalse);
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('one_store_handle_survives_close_and_reopen', () async {
    final store = MapStore();
    final handle = DartSecretStore.of(store);
    final root = newRoot();
    final first = await open(handle, root);
    final acct = await create(first);
    await first.shutdownAndClose();
    expect(handle.isDisposed, isFalse);

    final again = await open(handle, root);
    expect(
      await again.revealNsec(accountRef: acct.accountIdHex),
      startsWith('nsec1'),
    );
    await again.shutdownAndClose();
    expect(handle.isDisposed, isFalse);
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('one_store_handle_serves_two_roots_at_once', () async {
    final store = MapStore();
    final handle = DartSecretStore.of(store);
    final a = await open(handle);
    final b = await open(handle);
    final accA = await create(a);
    final accB = await create(b);
    expect(
      await a.revealNsec(accountRef: accA.accountIdHex),
      startsWith('nsec1'),
    );
    expect(
      await b.revealNsec(accountRef: accB.accountIdHex),
      startsWith('nsec1'),
    );
    expect(store.calls.where((c) => c == 'write'), hasLength(2));
    await a.shutdownAndClose();
    await b.shutdownAndClose();
    expect(handle.isDisposed, isFalse);
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('secret_not_found_is_absence', () async {
    final error = await revealWhenLoadThrows(
      const MarmotKitError.secretNotFound(details: 'no key here'),
    );
    expect(error, isA<MarmotKitError_SecretNotFound>());
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('keystore_unavailable_passes_through_with_its_details', () async {
    final error = await revealWhenLoadThrows(
      const MarmotKitError.keystoreUnavailable(details: 'vault locked'),
    );
    expect(error, isA<MarmotKitError_KeystoreUnavailable>());
    final details = (error! as MarmotKitError_KeystoreUnavailable).details;
    expect(details, contains('vault locked'));
    expect(details, isNot(contains('MarmotKitError')));
  }, timeout: const Timeout(Duration(minutes: 2)));

  // The adapter passes the variant on intact; upstream then folds every variant but SecretNotFound
  // and KeystoreUnavailable into KeystoreUnavailable, keeping its message (secret_store.rs:122-131).
  test('other_marmot_error_reaches_upstream_unchanged', () async {
    final error = await revealWhenLoadThrows(
      const MarmotKitError.runtime(details: 'disk on fire'),
    );
    expect(error, isA<MarmotKitError_KeystoreUnavailable>());
    final details = (error! as MarmotKitError_KeystoreUnavailable).details;
    expect(details, contains('marmot runtime error: disk on fire'));
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('plain_throw_becomes_keystore_unavailable_with_its_text', () async {
    final error = await revealWhenLoadThrows(StateError('raw throw from Dart'));
    expect(error, isA<MarmotKitError_KeystoreUnavailable>());
    final details = (error! as MarmotKitError_KeystoreUnavailable).details;
    expect(details, contains('Bad state: raw throw from Dart'));
    expect(details, isNot(contains('#0 ')));
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('throwable_with_throwing_toString_becomes_error', () async {
    final error = await revealWhenLoadThrows(BadToString());
    expect(error, isA<MarmotKitError_KeystoreUnavailable>());
    final details = (error! as MarmotKitError_KeystoreUnavailable).details;
    expect(details, contains('BadToString'));
  }, timeout: const Timeout(Duration(minutes: 2)));

  // Logs in with [signer] on a fresh root; returns the error, or null.
  Future<Object?> loginWith(DartExternalAccountSigner signer) async {
    final m = await open(DartSecretStore.of(MapStore()));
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

  DartExternalAccountSigner signer(Future<String> Function() publicKey) =>
      DartExternalAccountSigner.of(FnSigner(publicKey));

  test('external_signer_rejection_is_rejected', () async {
    final error = await loginWith(
      signer(() async => throw const MarmotKitError.externalSignerRejected()),
    );
    expect(error, isA<MarmotKitError_ExternalSignerRejected>());
  }, timeout: const Timeout(Duration(minutes: 2)));

  // Upstream turns the signer's error into text inside the error it picks for the call.
  test('external_signer_plain_throw_reaches_upstream_as_runtime', () async {
    final error = await loginWith(
      signer(() async => throw StateError('amber not installed')),
    );
    expect(error, isA<MarmotKitError>());
    expect(error, isNot(isA<MarmotKitError_ExternalSignerRejected>()));
    expect(
      error.toString(),
      contains('marmot runtime error: Bad state: amber not installed'),
    );
    expect(error.toString(), isNot(contains('#0 ')));
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('one_signer_handle_serves_two_logins', () async {
    var calls = 0;
    final handle = signer(() async {
      calls++;
      throw const MarmotKitError.externalSignerRejected();
    });
    expect(
      await loginWith(handle),
      isA<MarmotKitError_ExternalSignerRejected>(),
    );
    expect(
      await loginWith(handle),
      isA<MarmotKitError_ExternalSignerRejected>(),
    );
    expect(calls, 2);
    expect(handle.isDisposed, isFalse);
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('external_signer_waits_past_ten_seconds', () async {
    final sw = Stopwatch()..start();
    final error = await loginWith(
      signer(() async {
        await Future<void>.delayed(const Duration(seconds: 12));
        throw const MarmotKitError.externalSignerRejected();
      }),
    );
    expect(error, isA<MarmotKitError_ExternalSignerRejected>());
    expect(sw.elapsed, greaterThanOrEqualTo(const Duration(seconds: 12)));
  }, timeout: const Timeout(Duration(minutes: 1)));

  test('secret_store_waits_past_ten_seconds', () async {
    final store = MapStore();
    final m = await open(DartSecretStore.of(store));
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
    final m = await open(DartSecretStore.of(store));
    final acct = await create(m);
    final gate = Completer<void>();
    store.loadGate = gate.future;
    final pending = m.revealNsec(accountRef: acct.accountIdHex);

    final m2 = await open(DartSecretStore.of(MapStore()));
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
