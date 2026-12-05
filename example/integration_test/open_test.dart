// Platform-neutral open smoke test (Android, iOS, desktop). `just e2e`-style runs pass
// MARMOT_TEST_RELAY; on the Android emulator use ws://10.0.2.2:<port>, on a USB device
// `adb reverse tcp:<port> tcp:<port>` and ws://127.0.0.1:<port>.
//
// android_context_missing_is_clear needs the plugin's Context hook skipped: create
// files/MARMOT_SKIP_ANDROID_HOOK in the debug app before launching (see MarmotFlutterPlugin.kt) and pass
// --dart-define=MARMOT_SKIP_ANDROID_HOOK=true, which also skips the other test.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'support.dart';

const relay = String.fromEnvironment('MARMOT_TEST_RELAY');
const skipHook = bool.fromEnvironment('MARMOT_SKIP_ANDROID_HOOK');

Future<Marmot> _open(String root) async => Marmot.newWithConfiguration(
  rootPath: root,
  relayUrls: const [relay],
  options: MarmotOptions(
    relayPolicy: RelayPolicyFfi.allowLoopbackRelaysAndBlobs,
    secretStore: await buildSecretStore(MemoryStore()),
    deployment: marmotDeploymentNeutral(),
  ),
);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(RustLib.init);

  test('open_on_device_creates_identity', skip: skipHook, () async {
    if (relay.isEmpty) fail('pass --dart-define=MARMOT_TEST_RELAY=<url>');
    final dir = await (await getApplicationSupportDirectory()).createTemp(
      'open-test',
    );
    addTearDown(() => dir.delete(recursive: true));
    final m = await _open('${dir.path}/m');
    addTearDown(() async {
      if (!await m.storageIsClosed()) await m.shutdownAndClose();
    });
    await m.createIdentity(
      defaultRelays: const [relay],
      bootstrapRelays: const [relay],
      inboxRelays: const [relay],
    );
    expect((await m.listAccounts()).length, 1);
    await m.shutdownAndClose();
  });

  test(
    'android_context_missing_is_clear',
    skip: !(Platform.isAndroid && skipHook),
    () async {
      final dir = await (await getApplicationSupportDirectory()).createTemp(
        'open-test',
      );
      addTearDown(() => dir.delete(recursive: true));
      await expectLater(
        _open('${dir.path}/m'),
        throwsA(
          isA<StateError>().having(
            (e) => e.message,
            'message',
            'marmot_flutter: Android context not initialised for Marmot.newWithConfiguration; is the plugin registered?',
          ),
        ),
      );
    },
  );
}
