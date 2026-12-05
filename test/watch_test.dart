// Subscription streams against the host debug library (MARMOT_LIB, from `just build-rust`).
import 'dart:async';
import 'dart:io';

import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:marmot_flutter/src/watch.dart';
import 'mapstore.dart';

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
    m
        .watchChats(accountRef: 'nobody', includeArchived: false)
        .listen((_) {}, onError: events.add, onDone: done.complete);
    await done.future.timeout(const Duration(seconds: 5));
    expect(events, hasLength(1));
    expect(events.single, isA<MarmotKitError>());
    await m.shutdownAndClose();
  });

  test('watch_stream_emits_snapshot_first_then_releases_once', () async {
    final log = <String>[];
    var nexts = 0;
    final out = await watchStream<String, String>(
      () async => 'h',
      (_) => log.add('cancel'),
      (_) async => ++nexts <= 2 ? 'n$nexts' : null,
      snapshot: (_) async => 's',
      release: (_) => log.add('release'),
    ).toList();
    expect(out, ['s', 'n1', 'n2']);
    expect(log, ['cancel', 'release']);
  });

  test('watch_stream_cancel_completes_after_release', () async {
    final released = Completer<void>();
    final never = Completer<String?>();
    final s = watchStream<String, String>(
      () async => 'h',
      (_) => never.complete(null),
      (_) => never.future,
      release: (_) => released.complete(),
    ).listen((_) {});
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await s.cancel();
    expect(released.isCompleted, isTrue);
  });

  test('watch_timeline_messages_first_event_is_the_snapshot', () async {
    // TimelineMessagesSubscription.snapshot() and next() share a type, so watchX leads with it:
    // an existing, quiet group still yields its initial state.
    final relay = Platform.environment['MARMOT_TEST_RELAY'] ?? '';
    if (relay.isEmpty) fail('set MARMOT_TEST_RELAY (just test does)');
    final m = await Marmot.newWithConfiguration(
      rootPath: root.path,
      relayUrls: [relay],
      options: MarmotOptions(
        relayPolicy: RelayPolicyFfi.allowLoopbackRelaysAndBlobs,
        deployment: marmotDeploymentNeutral(),
        secretStore: await buildSecretStore(MapStore()),
      ),
    );
    final a = await m.createIdentity(
      defaultRelays: [relay],
      bootstrapRelays: [relay],
      inboxRelays: [relay],
    );
    await m.start();
    for (
      var i = 0;
      i < 100 &&
          await m.accountSetupReadiness(accountRef: a.label) !=
              AccountSetupReadinessFfi.networkReady;
      i++
    ) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    final g = await m.createGroup(
      accountRef: a.label,
      name: 'solo',
      memberRefs: const [],
    );
    final first = await m
        .watchTimelineMessages(accountRef: a.label, groupIdHex: g.groupIdHex)
        .first
        .timeout(const Duration(seconds: 10));
    expect(first, isA<TimelinePageFfi>());
    await m.shutdownAndClose();
  });
}
