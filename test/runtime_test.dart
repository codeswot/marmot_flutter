// Registry behaviour against the host debug library (MARMOT_LIB, from `just build-rust`).
import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'mapstore.dart';

MarmotOptions options() => MarmotOptions(
  relayPolicy: RelayPolicyFfi.allowLoopback,
  deployment: marmotDeploymentNeutral(),
);

final relay = Platform.environment['MARMOT_TEST_RELAY'] ?? '';

/// Stands in for a hot restart: [open] runs in an isolate that exits while a signer prompt is
/// still open, so Rust keeps the instance and its root.
Future<void> strandInDeadIsolate(Future<Marmot> Function() open) async {
  final lib = Platform.environment['MARMOT_LIB']!;
  final called = ReceivePort();
  final calledPort = called.sendPort;
  await Isolate.run(() async {
    await RustLib.init(externalLibrary: ExternalLibrary.open(lib));
    final m = await open();
    final signer = DartExternalAccountSigner.of(
      FnSigner(() {
        calledPort.send(null);
        return Completer<String>().future;
      }),
    );
    unawaited(
      m
          .loginExternalSigner(
            publicKey: '0' * 64,
            signer: signer,
            defaultRelays: [relay],
            bootstrapRelays: [relay],
            inboxRelays: [relay],
          )
          .then((_) {}, onError: (_) {}),
    );
    await Future<void>.delayed(const Duration(milliseconds: 500));
  });
  await called.first.timeout(
    const Duration(seconds: 1),
    onTimeout: () => fail('signer was never called'),
  );
}

void main() {
  late Directory root;

  setUpAll(() async {
    final lib = Platform.environment['MARMOT_LIB'];
    if (lib == null) {
      fail('set MARMOT_LIB to rust/target/debug/libmarmot_flutter.{dylib,so}');
    }
    await RustLib.init(externalLibrary: ExternalLibrary.open(lib));
  });
  setUp(() => root = Directory.systemTemp.createTempSync('marmot_runtime'));
  tearDown(() => root.deleteSync(recursive: true));

  test('second_open_same_isolate_is_runtime_busy', () async {
    final a = await Marmot.newWithConfiguration(
      rootPath: root.path,
      relayUrls: const [],
      options: options(),
    );
    await expectLater(
      Marmot.newWithConfiguration(
        rootPath: root.path,
        relayUrls: const [],
        options: options(),
      ),
      throwsA(const MarmotKitError.runtimeBusy()),
    );
    expect(await a.storageIsClosed(), isFalse);
    await a.shutdownAndClose();
  });

  test('open_waits_for_an_instance_closing_in_this_process', () async {
    final a = await Marmot.newWithConfiguration(
      rootPath: root.path,
      relayUrls: const [],
      options: options(),
    );
    // As when Android starts a new engine while the old one is still closing the root.
    final b = Marmot.newWithConfiguration(
      rootPath: root.path,
      relayUrls: const [],
      options: options(),
    );
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await a.shutdownAndClose();
    final m = await b;
    expect(await m.storageIsClosed(), isFalse);
    await m.shutdownAndClose();
  });

  test('live_owner_is_runtime_busy_for_another_constructor', () async {
    final a = await Marmot.newWithConfiguration(
      rootPath: root.path,
      relayUrls: const [],
      options: options(),
    );
    await expectLater(
      Marmot.newWithCursorPersistence(
        rootPath: root.path,
        relayUrls: const [],
        cursorPersistence: CursorPersistenceFfi.frozen,
        deployment: marmotDeploymentNeutral(),
      ),
      throwsA(const MarmotKitError.runtimeBusy()),
    );
    expect(await a.storageIsClosed(), isFalse);
    await a.shutdownAndClose();
  });

  test('stale_instance_from_another_constructor_is_replaced', () async {
    final path = root.path;
    await strandInDeadIsolate(
      () => Marmot.newWithOptions(
        rootPath: path,
        relayUrls: [relay],
        relayPolicy: RelayPolicyFfi.allowLoopback,
        deployment: marmotDeploymentNeutral(),
      ),
    );
    final m = await Marmot.newWithConfiguration(
      rootPath: path,
      relayUrls: const [],
      options: options(),
    ).timeout(const Duration(seconds: 10));
    expect(await m.storageIsClosed(), isFalse);
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 1)));

  test('stale_instance_is_replaced_with_the_callers_arguments', () async {
    final path = root.path;
    // The stranded instance uses the platform keyring; the replacement must use this store.
    await strandInDeadIsolate(
      () async => Marmot.newWithConfiguration(
        rootPath: path,
        relayUrls: [relay],
        options: options(),
      ),
    );
    final store = MapStore();
    final m = await Marmot.newWithConfiguration(
      rootPath: path,
      relayUrls: [relay],
      options: MarmotOptions(
        relayPolicy: RelayPolicyFfi.allowLoopback,
        deployment: marmotDeploymentNeutral(),
        secretStore: DartSecretStore.of(store),
      ),
    );
    await m.createIdentity(
      defaultRelays: [relay],
      bootstrapRelays: [relay],
      inboxRelays: [relay],
    );
    expect(
      store.calls,
      contains('write'),
      reason:
          'the caller\'s store, not the stranded instance\'s keyring, is used',
    );
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('reopen_after_close_constructs_new', () async {
    final a = await Marmot.newWithConfiguration(
      rootPath: root.path,
      relayUrls: const [],
      options: options(),
    );
    await a.shutdownAndClose();
    expect(await a.storageIsClosed(), isTrue);
    final b = await Marmot.newWithConfiguration(
      rootPath: root.path,
      relayUrls: const [],
      options: options(),
    );
    expect(await b.storageIsClosed(), isFalse);
    await b.shutdownAndClose();
  });

  test('reopen_after_shutdown_and_dispose_constructs_new', () async {
    final a = await Marmot.newWithConfiguration(
      rootPath: root.path,
      relayUrls: const [],
      options: options(),
    );
    await a.shutdown();
    a.dispose();
    final b = await Marmot.newWithConfiguration(
      rootPath: root.path,
      relayUrls: const [],
      options: options(),
    );
    expect(await b.storageIsClosed(), isFalse);
    await b.shutdownAndClose();
  });

  test('open_after_owner_exits_mid_signer_call_does_not_hang', () async {
    final path = root.path;
    await strandInDeadIsolate(
      () async => Marmot.newWithConfiguration(
        rootPath: path,
        relayUrls: [relay],
        options: options(),
      ),
    );
    final m = await Marmot.newWithConfiguration(
      rootPath: path,
      relayUrls: const [],
      options: options(),
    ).timeout(const Duration(seconds: 10));
    await m.listAccounts();
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 1)));

  test('open_without_rustlib_init_is_a_clear_error', () async {
    final opts = options();
    final path = root.path;
    // A fresh isolate has not run RustLib.init.
    await expectLater(
      Isolate.run(
        () => Marmot.newWithConfiguration(
          rootPath: path,
          relayUrls: const [],
          options: opts,
        ),
      ),
      throwsA(
        isA<StateError>().having(
          (e) => e.message,
          'message',
          contains('RustLib.init()'),
        ),
      ),
    );
  });
}
