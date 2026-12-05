// marmot_flutter: test for patch 7: when only some targets have a precompiled
// binary, only the others build from source.
import 'dart:io';
import 'dart:typed_data';

import 'package:build_tool/src/artifacts_provider.dart';
import 'package:build_tool/src/builder.dart';
import 'package:build_tool/src/cargo.dart';
import 'package:build_tool/src/options.dart';
import 'package:build_tool/src/target.dart';
import 'package:ed25519_edwards/ed25519_edwards.dart';
import 'package:path/path.dart' as path;
import 'package:test/test.dart';

class RecordingProvider extends ArtifactProvider {
  RecordingProvider({required super.environment, required super.userOptions});

  final built = <String>[];

  @override
  Future<List<Artifact>> buildFromSource(Target target) async {
    built.add(target.rust);
    return [];
  }
}

void main() {
  test('builds from source only the targets without a binary', () async {
    final kp = generateKey();
    final gz = Uint8List.fromList(gzip.encode([1, 2, 3]));
    // Only arm64 is published.
    const published = 'aarch64-linux-android_libmarmot_flutter.so.gz';
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) {
      final name = req.uri.pathSegments.last;
      final body = name == published
          ? gz
          : name == '$published.sig'
              ? sign(kp.privateKey, gz)
              : null;
      req.response.statusCode = body == null ? 404 : 200;
      if (body != null) req.response.add(body);
      req.response.close();
    });
    final dir = Directory.systemTemp.createTempSync('partial_');
    addTearDown(() {
      server.close(force: true);
      dir.deleteSync(recursive: true);
    });
    final manifestDir = Directory(path.join(dir.path, 'crate'));
    Directory(path.join(manifestDir.path, 'src')).createSync(recursive: true);
    File(path.join(manifestDir.path, 'Cargo.toml')).writeAsStringSync('');

    final provider = RecordingProvider(
      environment: BuildEnvironment(
        configuration: BuildConfiguration.release,
        crateOptions: CargokitCrateOptions(
          precompiledBinaries: PrecompiledBinaries(
            uriPrefix: 'http://127.0.0.1:${server.port}/precompiled_',
            publicKey: kp.publicKey,
          ),
        ),
        targetTempDir: path.join(dir.path, 'tmp'),
        manifestDir: manifestDir.path,
        crateInfo: CrateInfo(packageName: 'marmot_flutter'),
        isAndroid: true,
      ),
      userOptions: CargokitUserOptions(
        usePrecompiledBinaries: true,
        verboseLogging: false,
      ),
    );

    final targets = [
      'aarch64-linux-android',
      'armv7-linux-androideabi',
      'x86_64-linux-android',
    ].map((t) => Target.forRustTriple(t)!).toList();
    final result = await provider.getArtifacts(targets);

    expect(provider.built, ['armv7-linux-androideabi', 'x86_64-linux-android']);
    expect(result[targets.first]!.single.finalFileName, 'libmarmot_flutter.so');
  });
}
