// Registry behaviour against the host debug library (MARMOT_LIB, from `just build-rust`).
import 'dart:async';
import 'dart:io';
import 'dart:isolate';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'mapstore.dart';

Future<MarmotOptions> options() async => MarmotOptions(
  relayPolicy: RelayPolicyFfi.allowLoopback,
  deployment: await marmotDeploymentNeutral(),
);

void main() {
  late Directory root;
  final relay = Platform.environment['MARMOT_TEST_RELAY'] ?? '';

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
    final a = await Marmot.open(
      rootPath: root.path,
      relayUrls: const [],
      options: await options(),
    );
    await expectLater(
      Marmot.open(
        rootPath: root.path,
        relayUrls: const [],
        options: await options(),
      ),
      throwsA(const MarmotKitError.runtimeBusy()),
    );
    expect(await a.storageIsClosed(), isFalse);
    await a.shutdownAndClose();
  });

  test('open_after_owner_isolate_exits_replaces_stale_instance', () async {
    final lib = Platform.environment['MARMOT_LIB']!;
    final path = root.path;
    // Stands in for a hot restart: the opening isolate exits without closing.
    await Isolate.run(() async {
      await RustLib.init(externalLibrary: ExternalLibrary.open(lib));
      await Marmot.open(
        rootPath: path,
        relayUrls: const [],
        options: await options(),
      );
    });
    final store = MapStore();
    final m = await Marmot.open(
      rootPath: path,
      relayUrls: [relay],
      options: MarmotOptions(
        relayPolicy: RelayPolicyFfi.allowLoopback,
        deployment: await marmotDeploymentNeutral(),
        secretStore: await buildSecretStore(store),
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
      reason: 'the new store, not the dead isolate\'s, is used',
    );
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 2)));

  test('reopen_after_close_constructs_new', () async {
    final a = await Marmot.open(
      rootPath: root.path,
      relayUrls: const [],
      options: await options(),
    );
    await a.shutdownAndClose();
    expect(await a.storageIsClosed(), isTrue);
    final b = await Marmot.open(
      rootPath: root.path,
      relayUrls: const [],
      options: await options(),
    );
    expect(await b.storageIsClosed(), isFalse);
    await b.shutdownAndClose();
  });

  test('reopen_after_shutdown_and_dispose_constructs_new', () async {
    final a = await Marmot.open(
      rootPath: root.path,
      relayUrls: const [],
      options: await options(),
    );
    await a.shutdown();
    a.dispose();
    final b = await Marmot.open(
      rootPath: root.path,
      relayUrls: const [],
      options: await options(),
    );
    expect(await b.storageIsClosed(), isFalse);
    await b.shutdownAndClose();
  });

  test('open_after_owner_exits_mid_signer_call_does_not_hang', () async {
    final lib = Platform.environment['MARMOT_LIB']!;
    final path = root.path;
    final called = ReceivePort();
    final calledPort = called.sendPort;
    // Hot restart while a signer prompt is open: the call never answers.
    await Isolate.run(() async {
      await RustLib.init(externalLibrary: ExternalLibrary.open(lib));
      final m = await Marmot.open(
        rootPath: path,
        relayUrls: [relay],
        options: await options(),
      );
      final signer = await buildExternalSigner(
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
    final m = await Marmot.open(
      rootPath: path,
      relayUrls: const [],
      options: await options(),
    ).timeout(const Duration(seconds: 10));
    await m.listAccounts();
    await m.shutdownAndClose();
  }, timeout: const Timeout(Duration(minutes: 1)));

  test('open_without_rustlib_init_is_a_clear_error', () async {
    final opts = await options();
    final path = root.path;
    // A fresh isolate has not run RustLib.init.
    await expectLater(
      Isolate.run(
        () => Marmot.open(rootPath: path, relayUrls: const [], options: opts),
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
