import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter/marmot_flutter.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Opens the camera and returns the npub of the first QR code that holds a public key reference
/// (an npub, an nprofile, a `nostr:` URI or a `marmot://profile/` link), or null if closed.
Future<String?> scanNpub(BuildContext context, Marmot marmot) =>
    Navigator.of(context).push(
      MaterialPageRoute<String>(
        fullscreenDialog: true,
        builder: (_) => _ScanPage(marmot: marmot),
      ),
    );

class _ScanPage extends StatefulWidget {
  const _ScanPage({required this.marmot});

  final Marmot marmot;

  @override
  State<_ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<_ScanPage> {
  final _camera = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
  );
  bool _done = false;
  String? _rejected;

  @override
  void dispose() {
    _camera.dispose();
    super.dispose();
  }

  Future<void> _detect(BarcodeCapture capture) async {
    if (_done) return;
    for (final code in capture.barcodes) {
      final raw = code.rawValue?.trim();
      if (raw == null || raw.isEmpty || raw == _rejected) continue;
      // Upstream decodes every public key form a scan can carry.
      final hex = await widget.marmot.accountIdHex(reference: raw);
      final npub = hex == null
          ? null
          : await widget.marmot.npub(accountIdHex: hex);
      if (!mounted || _done) return;
      if (npub == null) {
        setState(() => _rejected = raw);
        continue;
      }
      _done = true;
      Navigator.pop(context, npub);
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Scan npub'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, c) {
          final side = (c.biggest.shortestSide * 0.7).clamp(200.0, 320.0);
          final window = Rect.fromCenter(
            center: c.biggest.center(Offset.zero),
            width: side,
            height: side,
          );
          return Stack(
            fit: StackFit.expand,
            children: [
              MobileScanner(
                controller: _camera,
                scanWindow: window,
                onDetect: _detect,
                errorBuilder: (context, error) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Text(
                      error.errorCode == MobileScannerErrorCode.permissionDenied
                          ? 'Camera access is off. Turn it on for this app in Settings to scan a code.'
                          : 'The camera could not start: ${error.errorDetails?.message ?? error.errorCode.name}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
              CustomPaint(painter: _Viewfinder(window)),
              Positioned(
                left: 24,
                right: 24,
                top: window.bottom + 28,
                child: Text(
                  _rejected == null
                      ? 'Point the camera at the npub QR code on the other device.'
                      : "That code isn't an npub. Try the code under Share npub.",
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Dims everything outside [window] and draws its rounded frame.
class _Viewfinder extends CustomPainter {
  const _Viewfinder(this.window);

  final Rect window;

  @override
  void paint(Canvas canvas, Size size) {
    final hole = RRect.fromRectAndRadius(window, const Radius.circular(24));
    canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRect(Offset.zero & size),
        Path()..addRRect(hole),
      ),
      Paint()..color = Colors.black54,
    );
    canvas.drawRRect(
      hole,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(_Viewfinder old) => old.window != window;
}
