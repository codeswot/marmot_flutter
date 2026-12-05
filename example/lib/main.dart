import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'accounts_page.dart';

const defaultRelay = 'wss://relay.us.whitenoise.chat';
const relayFromEnv = String.fromEnvironment(
  'MARMOT_RELAY',
  defaultValue: defaultRelay,
);

/// Opens Marmot under [root] with [relay] as its only relay. [secretStore] defaults to upstream's
/// OS keychain; tests pass an in-memory one.
Future<Marmot> openExampleMarmot({
  required String root,
  String relay = relayFromEnv,
  DartSecretStore? secretStore,
}) async {
  final marmot = await Marmot.open(
    rootPath: root,
    relayUrls: [relay],
    options: MarmotOptions(
      // A local relay (just e2e-app) is loopback and gets no public deployment services.
      relayPolicy: relay == defaultRelay
          ? null
          : RelayPolicyFfi.allowLoopbackRelaysAndBlobs,
      secretStore: secretStore,
      deployment: await (relay == defaultRelay
          ? marmotDeploymentWhiteNoise()
          : marmotDeploymentNeutral()),
    ),
  );
  await marmot.start();
  return marmot;
}

/// Runs [action]; shows any error in a SnackBar instead of swallowing it.
Future<void> guarded(
  BuildContext context,
  Future<void> Function() action,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
  } catch (e) {
    messenger.showSnackBar(SnackBar(content: Text('$e')));
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await RustLib.init();
  final root = '${(await getApplicationSupportDirectory()).path}/marmot';
  runApp(
    ExampleApp(
      open: () => openExampleMarmot(root: root),
      relay: relayFromEnv,
    ),
  );
}

class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key, required this.open, required this.relay});

  final Future<Marmot> Function() open;
  final String relay;

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  late final Future<Marmot> _marmot = widget.open();

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'marmot_flutter example',
    home: FutureBuilder<Marmot>(
      future: _marmot,
      builder: (context, snap) {
        if (snap.hasError) {
          return Scaffold(
            body: Center(child: Text('open failed: ${snap.error}')),
          );
        }
        if (!snap.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return AccountsPage(marmot: snap.data!, relay: widget.relay);
      },
    ),
  );
}
