// Subscription streams against the host debug library (MARMOT_LIB, from `just build-rust`).
import 'dart:async';
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:marmot_flutter/src/watch.dart';

Future<Marmot> open(String root) async => Marmot.newWithConfiguration(
  rootPath: root,
  relayUrls: const [],
  options: MarmotOptions(
    relayPolicy: RelayPolicyFfi.allowLoopback,
    deployment: marmotDeploymentNeutral(),
  ),
);

void main() {
  late Directory root;

  // The host test library isn't on the default search path, so load it explicitly.
  setUpAll(() async {
    final lib = Platform.environment['MARMOT_LIB'];
    if (lib == null) {
      fail('set MARMOT_LIB to rust/target/debug/libmarmot_flutter.{dylib,so}');
    }
    await RustLib.init(externalLibrary: ExternalLibrary.open(lib));
  });
  setUp(() => root = Directory.systemTemp.createTempSync('marmot_watch'));
  tearDown(() => root.deleteSync(recursive: true));

  test('watch_cancel_on_idle_returns_fast', () async {
    final m = await open(root.path);
    final sub = await m.subscribeEvents();
    final s = sub.watch().listen((_) {});
    await Future<void>.delayed(const Duration(seconds: 1));
    await s.cancel().timeout(const Duration(milliseconds: 500));
    sub.dispose();
    await m.shutdownAndClose();
  });

  test('watch_cancel_before_subscribe_resolves_still_cancels', () async {
    final m = await open(root.path);
    final sub = await m.subscribeEvents();
    final s = sub.watch().listen((_) {});
    await s.cancel().timeout(const Duration(milliseconds: 500));
    sub.dispose();
    await m.shutdownAndClose();
  });

  test('watch_ends_after_shutdown', () async {
    final m = await open(root.path);
    final sub = await m.subscribeEvents();
    final done = Completer<void>();
    sub.watch().listen((_) {}, onDone: done.complete);
    await Future<void>.delayed(const Duration(milliseconds: 200));
    await m.shutdownAndClose();
    await done.future.timeout(const Duration(seconds: 5));
    sub.dispose();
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
    final events = <Object>[];
    final done = Completer<void>();
    watchStream<String, String>(
      () async => 'h',
      (_) {},
      (_) async => throw StateError('boom'),
    ).listen((_) {}, onError: events.add, onDone: done.complete);
    await done.future.timeout(const Duration(seconds: 5));
    expect(events.single, isA<StateError>());
  });

  test('watch_stream_cancels_when_the_loop_ends', () async {
    final log = <String>[];
    var nexts = 0;
    final out = await watchStream<String, String>(
      () async => 'h',
      (_) => log.add('cancel'),
      (_) async => ++nexts <= 2 ? 'n$nexts' : null,
    ).toList();
    expect(out, ['n1', 'n2']);
    expect(log, ['cancel']);
  });

  test('watch_stream_cancel_completes_after_the_loop_ends', () async {
    final never = Completer<String?>();
    final s = watchStream<String, String>(
      () async => 'h',
      (_) => never.complete(null),
      (_) => never.future,
    ).listen((_) {});
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await s.cancel();
    expect(never.isCompleted, isTrue);
  });

  test('second_watch_on_a_handle_fails_clearly', () async {
    final m = await open(root.path);
    final sub = await m.subscribeEvents();
    final first = sub.watch().listen((_) {});
    await Future<void>.delayed(const Duration(milliseconds: 50));
    final err = Completer<Object>();
    sub.watch().listen((_) {}, onError: err.complete);
    expect(
      await err.future.timeout(const Duration(seconds: 2)),
      isA<StateError>(),
    );
    await first.cancel();
    sub.dispose();
    await m.shutdownAndClose();
  });

  test('watch_after_dispose_delivers_the_error_then_ends', () async {
    final m = await open(root.path);
    final sub = await m.subscribeEvents();
    sub.dispose();
    final errors = <Object>[];
    final done = Completer<void>();
    sub.watch().listen((_) {}, onError: errors.add, onDone: done.complete);
    await done.future.timeout(const Duration(seconds: 5));
    expect(errors, hasLength(1));
    await m.shutdownAndClose();
  });
}
