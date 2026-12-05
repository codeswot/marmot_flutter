// marmot_flutter: tests for patch 8 (gzip precompiled assets; the signature
// covers the compressed bytes).
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:build_tool/src/artifacts_provider.dart';
import 'package:build_tool/src/precompile_binaries.dart';
import 'package:build_tool/src/target.dart';
import 'package:ed25519_edwards/ed25519_edwards.dart';
import 'package:test/test.dart';

void main() {
  final kp = generateKey(); // same as `gen-key`
  final rnd = Random(1);
  final raw =
      Uint8List.fromList(List.generate(1 << 20, (_) => rnd.nextInt(256)));
  final gz = Uint8List.fromList(gzip.encode(raw));
  final sig = sign(kp.privateKey, gz);

  test('returns the original bytes', () {
    expect(verifyAndInflate(gz, sig, kp.publicKey), raw);
  });

  test('rejects a corrupted download', () {
    final bad = Uint8List.fromList(gz)..[gz.length ~/ 2] ^= 1;
    expect(verifyAndInflate(bad, sig, kp.publicKey), isNull);
  });

  test('rejects a signature over the uncompressed bytes', () {
    expect(
        verifyAndInflate(gz, sign(kp.privateKey, raw), kp.publicKey), isNull);
  });

  test('rejects a signature from another key', () {
    expect(verifyAndInflate(gz, sig, generateKey().publicKey), isNull);
  });

  test('rejects signed bytes that are not valid gzip', () {
    // An uncompressed asset, and a gzip with a broken CRC.
    final badCrc = Uint8List.fromList(gz)..[gz.length - 6] ^= 1;
    for (final bytes in [raw, badCrc]) {
      expect(
        verifyAndInflate(bytes, sign(kp.privateKey, bytes), kp.publicKey),
        isNull,
      );
    }
  });

  test('precompiled asset names', () {
    final t = Target.forRustTriple('aarch64-linux-android')!;
    expect(PrecompileBinaries.fileName(t, 'libx.so'),
        'aarch64-linux-android_libx.so.gz');
    expect(PrecompileBinaries.signatureFileName(t, 'libx.so'),
        'aarch64-linux-android_libx.so.gz.sig');
  });
}
