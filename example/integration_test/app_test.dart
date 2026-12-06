// Drives the example app's UI against a local relay: create two identities, switch between them,
// create a group from one, accept the invitation in the other, and send a message back. Both accounts live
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

/// Phone width, so the chat list pushes the conversation on its own route.
void phoneLayout(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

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
    phoneLayout(tester);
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
        lastAccountFile: '${dir.path}/last_account',
      ),
    );
    // The first identity from the welcome card, the second from the account sheet.
    await pumpUntil(
      tester,
      'welcome',
      () => find.text('Create identity').evaluate().isNotEmpty,
    );
    await tester.tap(find.text('Create identity'));
    await pumpUntil(
      tester,
      'chats of account 1',
      () => find.byTooltip('Accounts').evaluate().isNotEmpty,
    );
    await tester.tap(find.byTooltip('Accounts'));
    await pumpUntil(
      tester,
      'account sheet',
      () => find.text('Create identity').evaluate().isNotEmpty,
    );
    await tester.pump(const Duration(milliseconds: 500)); // sheet sliding in
    await tester.tap(find.text('Create identity'));
    final accounts = <AccountSummaryFfi>[];
    final created = Stopwatch()..start();
    while (accounts.length < 2) {
      if (created.elapsed > const Duration(seconds: 45)) {
        fail('account 2 never created');
      }
      await tester.runAsync(() async {
        accounts
          ..clear()
          ..addAll(await marmot.listAccounts());
        await Future<void>.delayed(const Duration(milliseconds: 100));
      });
      await tester.pump();
    }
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

    /// Switches to [a] from the account sheet.
    Future<void> openAccount(AccountSummaryFfi a) async {
      // A conversation still sliding out would hide the chats page's buttons.
      await pumpUntil(
        tester,
        'chats page alone',
        () =>
            find.byTooltip('Back').evaluate().isEmpty &&
            find.byTooltip('Accounts').evaluate().isNotEmpty,
      );
      await tester.tap(find.byTooltip('Accounts'));
      await pumpUntil(
        tester,
        'account sheet',
        () => find.byKey(ValueKey(a.accountIdHex)).evaluate().isNotEmpty,
      );
      await tester.pump(const Duration(milliseconds: 500)); // sheet sliding in
      await tester.tap(find.byKey(ValueKey(a.accountIdHex)));
      await pumpUntil(
        tester,
        'account sheet closed',
        () => find.byType(BottomSheet).evaluate().isEmpty,
      );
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
          find.text('New group').evaluate().isNotEmpty,
    );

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
    await tester.longPress(find.text('hello from bob').last);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('React'));
    await pumpUntil(
      tester,
      'Alice reaction shown',
      () => find.textContaining('👍 1').evaluate().isNotEmpty,
    );
  }, timeout: const Timeout(Duration(minutes: 4)));

  testWidgets('lifecycle_pause_closes_and_resume_reopens', (tester) async {
    phoneLayout(tester);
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
        lastAccountFile: '${dir.path}/last_account',
      ),
    );
    await pumpUntil(
      tester,
      'welcome',
      () => find.text('Create identity').evaluate().isNotEmpty,
    );
    await tester.tap(find.text('Create identity'));
    await pumpUntil(
      tester,
      'chats page',
      () => find.byTooltip('New group').evaluate().isNotEmpty,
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
    // No frames are drawn while paused, so the pages are rebuilt only after resume.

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
          find.byTooltip('New group').evaluate().isNotEmpty,
    );
    expect(await tester.runAsync(opened.last.storageIsClosed), isFalse);
  }, timeout: const Timeout(Duration(minutes: 2)));
}
