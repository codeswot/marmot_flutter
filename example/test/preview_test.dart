import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:marmot_flutter_example/preview.dart';
import 'package:thumbhash/thumbhash.dart' as th;

void main() {
  // Expected values from fast-thumbhash 0.2.0 (what MDK uses), for bytes (i * 37 + 11) % 256.
  test('base91 matches fast-thumbhash', () {
    const expected = {
      0: '',
      1: 'LA',
      2: 'MtB',
      3: 'MtsH',
      7: 'Mtt0MW|2O',
      13: 'Mtt0MW|25vDiBcS+',
      25: 'Mtt0MW|25vDiBcS+myY.Y {dHVNo{SI',
      31: 'Mtt0MW|25vDiBcS+myY.Y {dHVNo{S6:p,FuRi',
    };
    expected.forEach((len, b91) {
      final data = Uint8List.fromList([
        for (var i = 0; i < len; i++) (i * 37 + 11) % 256,
      ]);
      expect(base91Encode(data), b91, reason: 'length $len');
      expect(base91Decode(b91), data, reason: 'length $len');
    });
  });

  // fast-thumbhash rounds the detail terms differently from the reference encoder, so the
  // header (average colour, scale, layout) is equal and the hashes decode alike.
  test('thumbhash interoperates with fast-thumbhash', () {
    final rgba = Uint8List.fromList([
      for (var y = 0; y < 3; y++)
        for (var x = 0; x < 4; x++) ...[x * 60, y * 100, 128, 255],
    ]);
    final rust = Uint8List.fromList([
      218, 230, 9, 61, 156, 129, 119, 136, 128, 135, 136, 136, 135, 136, 136, //
      120, 113, 128, 24, 247, 120,
    ]);
    final dart = th.rgbaToThumbHash(4, 3, rgba);
    expect(dart.sublist(0, 5), rust.sublist(0, 5));
    expect(dart.length, rust.length);
    final fromRust = th.thumbHashToRGBA(rust),
        fromDart = th.thumbHashToRGBA(dart);
    expect(
      (fromRust.width, fromRust.height),
      (fromDart.width, fromDart.height),
    );
    expect(thumbhashImage(base91Encode(rust)), isNotNull);
  });

  test('dim parses WxH only', () {
    expect(dimAspectRatio('1600x900'), 1600 / 900);
    expect(dimAspectRatio('0x900'), isNull);
    expect(dimAspectRatio('wide'), isNull);
    expect(dimAspectRatio(null), isNull);
  });

  testWidgets('imagePreview gives dim and a decodable thumbhash', (t) async {
    await t.runAsync(() async {
      final recorder = ui.PictureRecorder();
      Canvas(recorder).drawRect(
        const Rect.fromLTWH(0, 0, 400, 200),
        Paint()..color = Colors.teal,
      );
      final image = await recorder.endRecording().toImage(400, 200);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      final preview = await imagePreview(png!.buffer.asUint8List());
      expect(preview?.dim, '400x200');
      expect(thumbhashImage(preview!.thumbhash), isNotNull);
    });
  });
}
