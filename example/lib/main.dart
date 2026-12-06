import 'dart:io';
import 'dart:ui' show AppExitResponse;

import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'accounts_page.dart';
import 'ui.dart';

const defaultRelay = 'wss://relay.us.whitenoise.chat';
const relayFromEnv = String.fromEnvironment(
  'MARMOT_RELAY',
  defaultValue: defaultRelay,
);

/// The example's Marmot root. Windows keeps it under %LOCALAPPDATA%: path_provider's support
/// directory there is Roaming AppData, which follows the user to other machines.
Future<String> marmotRoot() async {
  if (Platform.isWindows) {
    final local = Platform.environment['LOCALAPPDATA'];
    if (local == null || local.isEmpty) {
      throw StateError('LOCALAPPDATA is not set');
    }
    return '$local\\marmot_flutter_example\\marmot';
  }
  return '${(await getApplicationSupportDirectory()).path}/marmot';
}

/// Opens Marmot under [root] with [relay] as its only relay. [secretStore] defaults to upstream's
/// OS keychain; tests pass an in-memory one.
Future<Marmot> openExampleMarmot({
  required String root,
  String relay = relayFromEnv,
  DartSecretStore? secretStore,
}) async {
  final whiteNoise = marmotDeploymentWhiteNoise();
  final marmot = await Marmot.newWithConfiguration(
    rootPath: root,
    relayUrls: [relay],
    options: MarmotOptions(
      // A local relay (just e2e-app) is loopback and gets no public deployment services.
      relayPolicy: relay == defaultRelay
          ? null
          : RelayPolicyFfi.allowLoopbackRelaysAndBlobs,
      clientName: 'marmot_flutter_example',
      devicePlatform: Platform.operatingSystem,
      secretStore: secretStore,
      // Neutral whatever the relay, since its keychainService must never change after install.
      // On the public relay it borrows White Noise's Blossom servers, which are public, so new
      // groups take images and profile pictures can be uploaded.
      deployment: relay == defaultRelay
          ? marmotDeploymentNeutral().copyWith(
              newGroupMediaEndpoints: whiteNoise.newGroupMediaEndpoints,
              groupImageEndpoint: whiteNoise.groupImageEndpoint,
              profileImageEndpoint: whiteNoise.profileImageEndpoint,
            )
          : marmotDeploymentNeutral(),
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
  final root = await marmotRoot();
  runApp(
    ExampleApp(
      open: () => openExampleMarmot(root: root),
      relay: relayFromEnv,
      lastAccountFile: '$root.last_account',
    ),
  );
}

/// The open Marmot, or null while the app is paused and the runtime is closed.
class MarmotScope extends InheritedWidget {
  const MarmotScope({super.key, required this.marmot, required super.child});

  final Marmot? marmot;

  @override
  bool updateShouldNotify(MarmotScope old) => marmot != old.marmot;
}

/// Builds [page] on the open Marmot, or a spinner while it's closed. A reopened Marmot gets a
/// fresh page, so the page opens its windows on the new instance.
Widget withMarmot(BuildContext context, Widget Function(Marmot marmot) page) {
  final marmot = context
      .dependOnInheritedWidgetOfExactType<MarmotScope>()
      ?.marmot;
  if (marmot == null) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
  return KeyedSubtree(key: ObjectKey(marmot), child: page(marmot));
}

class ExampleApp extends StatefulWidget {
  ExampleApp({
    super.key,
    required this.open,
    required this.relay,
    required this.lastAccountFile,
    bool? closeOnPause,
  }) : closeOnPause = closeOnPause ?? (Platform.isAndroid || Platform.isIOS);

  final Future<Marmot> Function() open;
  final String relay;

  /// Where the app keeps the id of the account last shown. Upstream has no active account; that
  /// is the host's to remember.
  final String lastAccountFile;

  /// Close the runtime on pause and open a new one on resume, as upstream asks of mobile hosts.
  /// On by default on Android and iOS.
  final bool closeOnPause;

  @override
  State<ExampleApp> createState() => _ExampleAppState();
}

class _ExampleAppState extends State<ExampleApp> {
  Marmot? _marmot;
  Object? _error;
  late final AppLifecycleListener _lifecycle;
  // Opens and closes run one at a time, so a quick pause and resume can't overlap.
  Future<void> _pending = Future.value();

  @override
  void initState() {
    super.initState();
    final pause = widget.closeOnPause;
    _lifecycle = AppLifecycleListener(
      onPause: pause ? () => _queue(_close) : null,
      onDetach: pause ? () => _queue(_close) : null,
      onResume: pause ? () => _queue(_open) : null,
      onExitRequested: () async {
        await _queue(_close);
        return AppExitResponse.exit;
      },
    );
    _queue(_open);
  }

  Future<void> _queue(Future<void> Function() step) =>
      _pending = _pending.then((_) => step()).catchError((Object e) {
        if (mounted) setState(() => _error = e);
      });

  Future<void> _open() async {
    if (_marmot != null) return;
    final marmot = await widget.open();
    if (!mounted) return marmot.shutdownAndClose();
    setState(() {
      _marmot = marmot;
      _error = null;
    });
  }

  /// Drops the instance, then closes storage and releases the root. Flutter draws no frames while
  /// paused, so the pages are torn down only after resume, and their windows are dead handles by
  /// then.
  Future<void> _close() async {
    final marmot = _marmot;
    if (marmot == null) return;
    setState(() => _marmot = null);
    await marmot.shutdownAndClose();
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MarmotScope(
    marmot: _marmot,
    child: MaterialApp(
      title: 'Marmot',
      debugShowCheckedModeBanner: false,
      theme: exampleTheme(Brightness.light),
      darkTheme: exampleTheme(Brightness.dark),
      builder: (context, navigator) => _error == null
          ? navigator!
          : Scaffold(
              body: EmptyState(
                icon: Icons.error_outline_rounded,
                message: 'Could not open Marmot.\n$_error',
              ),
            ),
      home: Builder(
        builder: (context) => withMarmot(
          context,
          (marmot) => AccountsPage(
            marmot: marmot,
            relay: widget.relay,
            lastAccountFile: widget.lastAccountFile,
          ),
        ),
      ),
    ),
  );
}
