// Drives the example app's UI against a local relay: create two identities, list them, create a
// group from one, accept the invitation in the other, and send a message back. Both accounts live
// in one Marmot instance. Run with `just e2e-app`. Image upload is not covered (needs a Blossom server).
// Also: pausing closes the runtime and resuming opens a new one.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:marmot_flutter_example/main.dart';
import 'package:path_provider/path_provider.dart';

import 'support.dart';

const relay = String.fromEnvironment('MARMOT_RELAY');

Future<void> pumpUntil(
  WidgetTester tester,
  String what,
  bool Function() done,
) async {
  final clock = Stopwatch()..start();
  while (!done()) {
    if (clock.elapsed > const Duration(seconds: 45)) {
      fail(
        'timed out: $what; texts: ${find.byType(Text).evaluate().map((e) => (e.widget as Text).data).toList()} snackbars: ${find.byType(SnackBar).evaluate().map((e) => ((e.widget as SnackBar).content as Text).data).toList()}',
      );
    }
    // Real delay: FFI futures complete in real time, not fake-async time.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pump();
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(RustLib.init);

  testWidgets('create identities, group, accept, message through the UI', (
    tester,
  ) async {
    if (relay.isEmpty || relay == defaultRelay) {
      fail(
        'run with --dart-define=MARMOT_RELAY=<local relay> (just e2e-app does)',
      );
    }
    final dir = await (await getApplicationSupportDirectory()).createTemp(
      'app-test',
    );
    addTearDown(() => dir.delete(recursive: true));
    final store = DartSecretStore.of(MemoryStore());
    late Marmot marmot;
    addTearDown(() async {
      if (!await marmot.storageIsClosed()) await marmot.shutdownAndClose();
    });

    await tester.pumpWidget(
      ExampleApp(
        relay: relay,
        open: () async => marmot = await openExampleMarmot(
          root: '${dir.path}/m',
          relay: relay,
          secretStore: store,
        ),
      ),
    );
    await pumpUntil(
      tester,
      'accounts page',
      () => find.text('Accounts').evaluate().isNotEmpty,
    );

    for (var n = 1; n <= 2; n++) {
      await tester.tap(find.text('Create identity'));
      await pumpUntil(
        tester,
        'account $n listed',
        () => find.byType(ListTile).evaluate().length == n,
      );
    }
    final accounts = await tester.runAsync(marmot.listAccounts) ?? [];
    expect(accounts.length, 2);
    final alice = accounts[0], bob = accounts[1];
    // Upstream publishes the key package in the background; inviting before NetworkReady fails.
    await tester.runAsync(() async {
      for (final a in accounts) {
        final clock = Stopwatch()..start();
        while (await marmot.accountSetupReadiness(accountRef: a.label) !=
            AccountSetupReadinessFfi.networkReady) {
          if (clock.elapsed > const Duration(seconds: 30)) {
            fail('${a.label} never NetworkReady');
          }
          await Future<void>.delayed(const Duration(milliseconds: 100));
        }
      }
    });

    ListTile tileFor(AccountSummaryFfi a) => tester
        .widgetList<ListTile>(find.byType(ListTile))
        .firstWhere((t) => (t.subtitle as Text).data == a.accountIdHex);
    // During a route transition the outgoing page's Back button is still on screen; tap once
    // only one is left.
    Future<void> back() async {
      await pumpUntil(
        tester,
        'one Back button',
        () => find.byTooltip('Back').evaluate().length == 1,
      );
      await tester.tap(find.byTooltip('Back'));
    }

    Future<void> openAccount(AccountSummaryFfi a) async {
      await tester.tap(find.byWidget(tileFor(a)));
      await pumpUntil(
        tester,
        'chats page',
        () => find.textContaining('Chats:').evaluate().isNotEmpty,
      );
      await tester.pump(const Duration(seconds: 1)); // route transition
    }

    // Alice invites Bob.
    await openAccount(alice);
    await tester.tap(find.byTooltip('New group'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.enterText(
      find.widgetWithText(TextField, 'Member npub'),
      bob.accountIdHex,
    );
    await tester.tap(find.text('Create'));
    await pumpUntil(
      tester,
      'group in Alice chat list',
      () =>
          find.byType(AlertDialog).evaluate().isEmpty &&
          find.byType(ListTile).evaluate().isNotEmpty,
    );
    await back();
    await tester.pump(const Duration(milliseconds: 500));

    // Bob accepts.
    await openAccount(bob);
    await pumpUntil(
      tester,
      'invitation in Bob chat list',
      () => find.text('Accept').evaluate().isNotEmpty,
    );
    await tester.tap(find.text('Accept'));
    await pumpUntil(
      tester,
      'invitation accepted',
      () => find.text('Accept').evaluate().isEmpty,
    );
    await tester.tap(find.text('New group'));
    await tester.pump(const Duration(seconds: 1));
    await pumpUntil(
      tester,
      'conversation page',
      () => find.byTooltip('Send').evaluate().isNotEmpty,
    );
    await tester.enterText(find.byType(TextField), 'hello from bob');
    await tester.tap(find.byTooltip('Send'));
    await pumpUntil(
      tester,
      'Bob sees own message',
      () => find.text('hello from bob').evaluate().length == 1,
    );
    await back();
    await tester.pump(const Duration(milliseconds: 500));
    await back();
    await tester.pump(const Duration(milliseconds: 500));

    // Alice receives it.
    await openAccount(alice);
    await tester.tap(find.text('New group'));
    await tester.pump(const Duration(seconds: 1));
    await pumpUntil(
      tester,
      'Alice receives Bob\'s message',
      () => find.text('hello from bob').evaluate().isNotEmpty,
    );
    // Alice reacts; the reaction chip appears through the window.
    await tester.tap(find.byTooltip('React'));
    await pumpUntil(
      tester,
      'Alice reaction shown',
      () => find.textContaining('👍 1').evaluate().isNotEmpty,
    );
  }, timeout: const Timeout(Duration(minutes: 4)));

  testWidgets('lifecycle_pause_closes_and_resume_reopens', (tester) async {
    if (relay.isEmpty || relay == defaultRelay) {
      fail(
        'run with --dart-define=MARMOT_RELAY=<local relay> (just e2e-app does)',
      );
    }
    final dir = await (await getApplicationSupportDirectory()).createTemp(
      'app-test',
    );
    addTearDown(() => dir.delete(recursive: true));
    final opened = <Marmot>[];
    addTearDown(() async {
      for (final m in opened) {
        if (!await m.storageIsClosed()) await m.shutdownAndClose();
      }
    });
    // One store for every open: the keys it holds outlive each instance.
    final keys = DartSecretStore.of(MemoryStore());

    await tester.pumpWidget(
      ExampleApp(
        relay: relay,
        closeOnPause: true,
        open: () async {
          final m = await openExampleMarmot(
            root: '${dir.path}/m',
            relay: relay,
            secretStore: keys,
          );
          opened.add(m);
          return m;
        },
      ),
    );
    await pumpUntil(
      tester,
      'accounts page',
      () => find.text('Accounts').evaluate().isNotEmpty,
    );
    await tester.tap(find.text('Create identity'));
    await pumpUntil(
      tester,
      'account listed',
      () => find.byType(ListTile).evaluate().length == 1,
    );
    await tester.tap(find.byType(ListTile));
    await pumpUntil(
      tester,
      'chats page',
      () => find.textContaining('Chats:').evaluate().isNotEmpty,
    );

    // Step through the states the platform reports; AppLifecycleListener asserts on skips.
    void lifecycle(List<AppLifecycleState> states) {
      for (final s in states) {
        tester.binding.handleAppLifecycleStateChanged(s);
      }
    }

    lifecycle([
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]);
    final first = opened.single;
    await tester.runAsync(() async {
      final clock = Stopwatch()..start();
      while (!await first.storageIsClosed()) {
        if (clock.elapsed > const Duration(seconds: 30)) {
          fail('never closed on pause');
        }
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    });
    await pumpUntil(
      tester,
      'loading while closed',
      () => find.textContaining('Chats:').evaluate().isEmpty,
    );

    lifecycle([
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]);
    await pumpUntil(
      tester,
      'chats page on the new instance',
      () =>
          opened.length == 2 &&
          find.textContaining('Chats:').evaluate().isNotEmpty,
    );
    expect(await tester.runAsync(opened.last.storageIsClosed), isFalse);
  }, timeout: const Timeout(Duration(minutes: 2)));
}
