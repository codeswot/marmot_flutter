// Subscription streams against the host debug library (MARMOT_LIB, from `just build-rust`).
import 'dart:async';
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_dart/marmot_dart.dart';

Future<Marmot> open(String root) async => Marmot.open(
      rootPath: root,
      relayUrls: const [],
      options: MarmotOptions(
        relayPolicy: RelayPolicyFfi.allowLoopback,
        deployment: await marmotDeploymentNeutral(),
      ),
    );

void main() {
  late Directory root;

  // The host test library is not on the default search path, so load it explicitly; Marmot.open
  // then leaves the already-initialised RustLib alone.
  setUpAll(() async {
    final lib = Platform.environment['MARMOT_LIB'];
    if (lib == null) fail('set MARMOT_LIB to rust/target/debug/libmarmot_dart.{dylib,so}');
    await RustLib.init(externalLibrary: ExternalLibrary.open(lib));
  });
  setUp(() => root = Directory.systemTemp.createTempSync('marmot_watch'));
  tearDown(() => root.deleteSync(recursive: true));

  test('watch_cancel_on_idle_returns_fast', () async {
    final m = await open(root.path);
    final s = m.watchEvents().listen((_) {});
    await Future<void>.delayed(const Duration(seconds: 1));
    await s.cancel().timeout(const Duration(milliseconds: 500));
    await m.shutdownAndClose();
  });

  test('watch_cancel_before_subscribe_resolves_still_cancels', () async {
    final m = await open(root.path);
    final s = m.watchEvents().listen((_) {});
    await s.cancel().timeout(const Duration(milliseconds: 500));
    await m.shutdownAndClose();
  });

  test('watch_ends_after_shutdown', () async {
    final m = await open(root.path);
    final done = Completer<void>();
    m.watchEvents().listen((_) {}, onDone: done.complete);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    await m.shutdownAndClose();
    await done.future.timeout(const Duration(seconds: 5));
  });

  test('subscription_watch_ends_on_cancel', () async {
    final m = await open(root.path);
    final sub = await m.subscribeEvents();
    final done = Completer<void>();
    sub.watch().listen((_) {}, onDone: done.complete);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    sub.cancel();
    await done.future.timeout(const Duration(milliseconds: 500));
    await m.shutdownAndClose();
  });

  test('watch_error_is_delivered_then_stream_ends', () async {
    final m = await open(root.path);
    final events = <Object>[];
    final done = Completer<void>();
    // Unknown account: upstream rejects the subscribe.
    m.watchChats(accountRef: 'nobody', includeArchived: false).listen((_) {}, onError: events.add, onDone: done.complete);
    await done.future.timeout(const Duration(seconds: 5));
    expect(events, hasLength(1));
    expect(events.single, isA<MarmotKitError>());
    await m.shutdownAndClose();
  });
}
