// Two accounts create a group, accept, message and leave through a local relay. Mirrors
// upstream's checked host recipe (marmot-uniffi tests/native_host_smoke.swift, NATIVE-HOST-TESTS.md
// at v0.20.0): injected in-memory stores, explicit relay lists, NetworkReady before inviting,
// Bob's chat list as the Welcome barrier, 30-second stage deadlines. Run with `just e2e`.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'support.dart';

const relay = String.fromEnvironment('MARMOT_TEST_RELAY');
const stageDeadline = Duration(seconds: 30);

/// Polls produced state rather than assuming a delay establishes it.
Future<void> waitUntil(String stage, Future<bool> Function() ready) async {
  final clock = Stopwatch()..start();
  while (!await ready()) {
    if (clock.elapsed > stageDeadline) {
      fail('timed out after ${stageDeadline.inSeconds} s: $stage');
    }
    await Future<void>.delayed(const Duration(milliseconds: 50));
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  // marmotDeploymentNeutral(), DartSecretStore.of and Marmot.newWithConfiguration all need the library loaded.
  setUpAll(RustLib.init);

  test(
    'two accounts create, accept, send, receive and leave over a local relay',
    () async {
      if (relay.isEmpty) {
        fail('run with --dart-define=MARMOT_TEST_RELAY=<url> (just e2e does)');
      }
      final base = Directory(
        '${(await getApplicationSupportDirectory()).path}/marmot-e2e',
      );
      final root = await (await base.create(recursive: true)).createTemp();
      addTearDown(() => root.delete(recursive: true));

      // One store for both roots: it keys each secret by account.
      final store = DartSecretStore.of(MemoryStore());
      Future<Marmot> open(String name) async {
        final m = await Marmot.newWithConfiguration(
          rootPath: '${root.path}/$name',
          relayUrls: const [relay],
          options: MarmotOptions(
            relayPolicy: RelayPolicyFfi.allowLoopbackRelaysAndBlobs,
            secretStore: store,
            deployment: marmotDeploymentNeutral(),
          ),
        );
        // Registered after the root's delete, so it runs first.
        addTearDown(() async {
          if (!await m.storageIsClosed()) await m.shutdownAndClose();
        });
        await m.start();
        return m;
      }

      Future<AccountSummaryFfi> networkReadyIdentity(
        Marmot m,
        String who,
      ) async {
        final account = await m.createIdentity(
          defaultRelays: const [relay],
          bootstrapRelays: const [relay],
          inboxRelays: const [relay],
        );
        await waitUntil('$who account publication (NetworkReady)', () async {
          final state = await m.accountSetupReadiness(
            accountRef: account.label,
          );
          if (state == AccountSetupReadinessFfi.recoveryRequired) {
            fail('$who account setup requires recovery');
          }
          return state == AccountSetupReadinessFfi.networkReady;
        });
        return account;
      }

      final alice = await open('alice');
      final bob = await open('bob');
      final bobAccount = await networkReadyIdentity(bob, 'Bob');
      final aliceAccount = await networkReadyIdentity(alice, 'Alice');

      // Diagnostics only: upstream's delivery barrier is the chat list, not a specific event.
      final bobEvents = <String>[];
      final eventsHandle = await bob.subscribeEvents();
      final eventsSub = eventsHandle.watch().listen(
        (e) => bobEvents.add(e.runtimeType.toString()),
      );
      addTearDown(() async {
        await eventsSub.cancel();
        eventsHandle.dispose();
      });

      final creation = await alice.createGroup(
        accountRef: aliceAccount.label,
        name: 'e2e',
        memberRefs: [bobAccount.accountIdHex],
      );
      final group = creation.groupIdHex;
      expect(
        group,
        isNotNull,
        reason: 'member outcomes: ${creation.memberOutcomes}',
      );
      final groupIdHex = group!;

      await waitUntil(
        'Bob Welcome delivery (group in Bob\'s chat list)',
        () async {
          final rows = await bob.chatList(
            accountRef: bobAccount.label,
            includeArchived: false,
          );
          return rows.any((r) => r.groupIdHex == groupIdHex);
        },
      );
      await bob.acceptGroupInvite(
        accountRef: bobAccount.label,
        groupIdHex: groupIdHex,
      );

      // Subscribed before sending, so the live update carrying the message cannot be missed.
      final timeline = await bob.subscribeTimelineMessages(
        accountRef: bobAccount.label,
        groupIdHex: groupIdHex,
        limit: 20,
      );
      final delivered = timeline
          .watch()
          .firstWhere(
            (page) => page.messages.any(
              (m) =>
                  m.plaintext == 'hello' &&
                  m.sender == aliceAccount.accountIdHex,
            ),
          )
          .timeout(
            stageDeadline,
            onTimeout: () => fail(
              'timed out after ${stageDeadline.inSeconds} s: Bob timeline receives "hello"',
            ),
          );
      await alice.sendText(
        accountRef: aliceAccount.label,
        groupIdHex: groupIdHex,
        text: 'hello',
      );
      await delivered;

      Future<bool> aliceSeesBob() async => (await alice.groupMembers(
        accountRef: aliceAccount.label,
        groupIdHex: groupIdHex,
      )).any((m) => m.memberIdHex == bobAccount.accountIdHex);
      expect(
        await aliceSeesBob(),
        isTrue,
        reason: 'Bob is a member before leaving',
      );
      await bob.leaveGroup(
        accountRef: bobAccount.label,
        groupIdHex: groupIdHex,
      );
      // Bob publishes a SelfRemove proposal; Alice, the admin, auto-commits it.
      await waitUntil(
        'Alice\'s member list drops Bob',
        () async => !await aliceSeesBob(),
      );

      // ignore: avoid_print
      print('E2E Bob events: $bobEvents');
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );
}
