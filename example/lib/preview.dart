import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:thumbhash/thumbhash.dart' as th;

/// The `dim` and `thumbhash` an image attachment carries, so receivers can show a blurred preview
/// at the right size while the image downloads. Null when the bytes don't decode as an image.
Future<({String dim, String thumbhash})?> imagePreview(Uint8List bytes) async {
  try {
    final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
    final descriptor = await ui.ImageDescriptor.encoded(buffer);
    final (w, h) = (descriptor.width, descriptor.height);
    // ThumbHash takes at most 100x100.
    final scale = 100 / (w > h ? w : h);
    final codec = await descriptor.instantiateCodec(
      targetWidth: scale < 1 ? (w * scale).round().clamp(1, 100) : w,
      targetHeight: scale < 1 ? (h * scale).round().clamp(1, 100) : h,
    );
    final image = (await codec.getNextFrame()).image;
    final rgba = await image.toByteData(
      format: ui.ImageByteFormat.rawStraightRgba,
    );
    final hash = th.rgbaToThumbHash(
      image.width,
      image.height,
      rgba!.buffer.asUint8List(),
    );
    image.dispose();
    codec.dispose();
    descriptor.dispose();
    buffer.dispose();
    return (dim: '${w}x$h', thumbhash: base91Encode(hash));
  } catch (_) {
    return null;
  }
}

/// A BMP of the preview a `thumbhash` describes, or null when it doesn't decode.
Uint8List? thumbhashImage(String? thumbhash) {
  if (thumbhash == null || thumbhash.isEmpty) return null;
  try {
    return th.rgbaToBmp(th.thumbHashToRGBA(base91Decode(thumbhash)));
  } catch (_) {
    return null;
  }
}

/// Width over height from a `WxH` dim, or null.
double? dimAspectRatio(String? dim) {
  final m = RegExp(r'^(\d+)x(\d+)$').firstMatch(dim ?? '');
  if (m == null) return null;
  final (w, h) = (int.parse(m[1]!), int.parse(m[2]!));
  return w == 0 || h == 0 ? null : w / h;
}

// MDK writes `thumbhash` as base91 with fast-thumbhash's alphabet (the space is part of it).
const _alphabet =
    'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!#\$%&()*+,./:;<=>?@[]^_`{|}~ ';

String base91Encode(Uint8List data) {
  final out = StringBuffer();
  var n = 0, bits = 0;
  for (final byte in data) {
    n |= byte << bits;
    bits += 8;
    if (bits > 13) {
      var v = n & 8191;
      if (v > 88) {
        n >>= 13;
        bits -= 13;
      } else {
        v = n & 16383;
        n >>= 14;
        bits -= 14;
      }
      out
        ..write(_alphabet[v % 91])
        ..write(_alphabet[v ~/ 91]);
    }
  }
  if (bits > 0) {
    out.write(_alphabet[n % 91]);
    if (bits > 7 || n > 90) out.write(_alphabet[n ~/ 91]);
  }
  return out.toString();
}

Uint8List base91Decode(String encoded) {
  final out = BytesBuilder(copy: false);
  var n = 0, bits = 0, queue = -1;
  for (final c in encoded.split('')) {
    final d = _alphabet.indexOf(c);
    if (d < 0) throw FormatException('not base91', encoded);
    if (queue < 0) {
      queue = d;
    } else {
      final v = queue + d * 91;
      queue = -1;
      n |= v << bits;
      bits += (v & 8191) > 88 ? 13 : 14;
      while (bits >= 8) {
        out.addByte(n & 255);
        n >>= 8;
        bits -= 8;
      }
    }
  }
  if (queue >= 0) out.addByte((n | (queue << bits)) & 255);
  return out.takeBytes();
}
