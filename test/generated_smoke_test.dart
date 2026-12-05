// Generated bridge against the host debug library (MARMOT_LIB, from `just build-rust`).
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_flutter/src/rust/api/generated/functions.dart';
import 'package:marmot_flutter/src/rust/api/generated/objects.dart';
import 'package:marmot_flutter/src/rust/api/generated/types.dart';
import 'package:marmot_flutter/src/rust/frb_generated.dart';

Future<Marmot> open(String root) async => Marmot.newWithConfiguration(
  rootPath: root,
  relayUrls: const [],
  options: MarmotOptions(
    relayPolicy: RelayPolicyFfi.allowLoopback,
    deployment: await marmotDeploymentNeutral(),
  ),
);

void main() {
  late Directory root;

  setUpAll(() async {
    final lib = Platform.environment['MARMOT_LIB'];
    if (lib == null) {
      fail('set MARMOT_LIB to rust/target/debug/libmarmot_flutter.{dylib,so}');
    }
    await RustLib.init(externalLibrary: ExternalLibrary.open(lib));
  });
  setUp(() => root = Directory.systemTemp.createTempSync('marmot_smoke'));
  tearDown(() => root.deleteSync(recursive: true));

  test('open_list_start_close', () async {
    final m = await open(root.path);
    expect(await m.listAccounts(), isEmpty);
    await m.start();
    await m.shutdownAndClose();
  });

  test('second_open_same_root_is_runtime_busy', () async {
    final m = await open(root.path);
    await expectLater(
      open(root.path),
      throwsA(const MarmotKitError.runtimeBusy()),
    );
    await m.shutdownAndClose();
  });

  test('u64_reaches_dart_as_int', () async {
    expect(
      await maxFileMediaCiphertextBytes(),
      isA<int>().having((v) => v > 0, 'positive', isTrue),
    );
  });

  test('idle_subscription_cancel_releases_next', () async {
    final m = await open(root.path);
    final sub = await m.subscribeEvents();
    var done = false;
    final pending = sub.next()..whenComplete(() => done = true);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(done, isFalse, reason: 'next() on an idle subscription must wait');
    sub.cancel();
    expect(await pending.timeout(const Duration(milliseconds: 500)), isNull);
    // A receive started after cancel returns at once too.
    expect(await sub.next().timeout(const Duration(milliseconds: 500)), isNull);
    await m.shutdownAndClose();
  });
}
