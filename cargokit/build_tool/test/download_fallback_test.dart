// marmot_flutter: tests for patches 7 and 8 on the download side: a failed
// download never fails the build, and only a verified file reaches the cache.
import 'dart:io';
import 'dart:typed_data';

import 'package:build_tool/src/artifacts_provider.dart';
import 'package:ed25519_edwards/ed25519_edwards.dart';
import 'package:path/path.dart' as path;
import 'package:test/test.dart';

void main() {
  final kp = generateKey();
  final raw = Uint8List.fromList(List.generate(4096, (i) => i % 251));
  final gz = Uint8List.fromList(gzip.encode(raw));
  final files = {
    '/lib.gz': gz,
    '/lib.gz.sig': sign(kp.privateKey, gz),
    '/bad.gz': gz,
    '/bad.gz.sig': sign(kp.privateKey, raw),
  };
  late HttpServer server;
  late Directory dir;
  late String finalPath;

  setUpAll(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) {
      final body = files[req.uri.path];
      req.response.statusCode = body == null ? 404 : 200;
      if (body != null) req.response.add(body);
      req.response.close();
    });
  });
  tearDownAll(() => server.close(force: true));
  setUp(() {
    dir = Directory.systemTemp.createTempSync('download_');
    finalPath = path.join(dir.path, 'lib');
  });
  tearDown(() => dir.deleteSync(recursive: true));

  Future<void> download(String base, String name) => downloadPrecompiled(
        url: Uri.parse('$base/$name'),
        signatureUrl: Uri.parse('$base/$name.sig'),
        key: kp.publicKey,
        finalPath: finalPath,
      );
  String local() => 'http://127.0.0.1:${server.port}';

  test('writes the verified, inflated file and no .part', () async {
    await download(local(), 'lib.gz');
    expect(File(finalPath).readAsBytesSync(), raw);
    expect(File('$finalPath.part').existsSync(), isFalse);
  });

  test('skips a missing release', () async {
    await download(local(), 'missing.gz');
    expect(File(finalPath).existsSync(), isFalse);
  });

  test('skips a bad signature', () async {
    await download(local(), 'bad.gz');
    expect(File(finalPath).existsSync(), isFalse);
  });

  test('an unreachable host falls back instead of throwing', () async {
    // .invalid never resolves (RFC 6761), like a build with no network.
    await download('http://marmot-flutter.invalid', 'lib.gz');
    expect(File(finalPath).existsSync(), isFalse);
  });

  test('a write that fails leaves nothing at the cache path', () async {
    Directory('$finalPath.part').createSync(); // the write to .part fails
    await download(local(), 'lib.gz');
    expect(File(finalPath).existsSync(), isFalse);
  });
}
