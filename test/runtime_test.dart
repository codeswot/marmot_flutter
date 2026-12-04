// Registry behaviour against the host debug library (MARMOT_LIB, from `just build-rust`).
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_dart/src/rust/api/generated/functions.dart';
import 'package:marmot_dart/src/rust/api/generated/types.dart';
import 'package:marmot_dart/src/rust/api/runtime.dart';
import 'package:marmot_dart/src/rust/frb_generated.dart';

Future<MarmotOptions> options() async => MarmotOptions(
      relayPolicy: RelayPolicyFfi.allowLoopback,
      deployment: await marmotDeploymentNeutral(),
    );

void main() {
  late Directory root;

  setUpAll(() async {
    final lib = Platform.environment['MARMOT_LIB'];
    if (lib == null) fail('set MARMOT_LIB to rust/target/debug/libmarmot_dart.{dylib,so}');
    await RustLib.init(externalLibrary: ExternalLibrary.open(lib));
  });
  setUp(() => root = Directory.systemTemp.createTempSync('marmot_runtime'));
  tearDown(() => root.deleteSync(recursive: true));

  test('reopen_same_root_returns_live_instance', () async {
    final a = await openMarmot(rootPath: root.path, relayUrls: const [], options: await options());
    final b = await openMarmot(rootPath: root.path, relayUrls: const [], options: await options());
    expect(await b.listAccounts(), isEmpty);
    expect(await a.storageIsClosed(), isFalse);
    await b.shutdownAndClose();
  });

  test('reopen_after_close_constructs_new', () async {
    final a = await openMarmot(rootPath: root.path, relayUrls: const [], options: await options());
    await a.shutdownAndClose();
    expect(await a.storageIsClosed(), isTrue);
    final b = await openMarmot(rootPath: root.path, relayUrls: const [], options: await options());
    expect(await b.storageIsClosed(), isFalse);
    await b.shutdownAndClose();
  });
}
