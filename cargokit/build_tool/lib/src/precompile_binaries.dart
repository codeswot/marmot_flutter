/// This is copied from Cargokit (which is the official way to use it currently)
/// Details: https://fzyzcjy.github.io/flutter_rust_bridge/manual/integrate/builtin
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:ed25519_edwards/ed25519_edwards.dart';
import 'package:github/github.dart';
import 'package:logging/logging.dart';
import 'package:path/path.dart' as path;

import 'artifacts_provider.dart';
import 'builder.dart';
import 'cargo.dart';
import 'crate_hash.dart';
import 'options.dart';
import 'rustup.dart';
import 'target.dart';
import 'util.dart';

final _log = Logger('precompile_binaries');

// marmot_flutter: split debug info and strip ELF artifacts when OBJCOPY is set.
// Same result as upstream's CARGO_PROFILE_RELEASE_STRIP=symbols, but the
// symbols survive in <library>.debug for symbolicating crashes.

/// The GNU build-id of [file], from `<readelf> --notes`.
String? buildId(String readelf, String file) {
  final out = runCommand(readelf, ['--elf-output-style=GNU', '--notes', file]);
  return RegExp(r'Build ID: ([0-9a-f]+)')
      .firstMatch(out.stdout as String)
      ?.group(1);
}

/// Writes `<library>.debug`, strips [library] in place and links it to the
/// debug file. Returns the debug file's path.
Future<String> splitDebugInfo({
  required String objcopy,
  required String library,
}) async {
  // rustup's llvm-tools has llvm-readobj, no llvm-readelf.
  final readelf = objcopy.replaceFirst(RegExp(r'objcopy$'), 'readobj');
  final debug = '$library.debug';
  runCommand(objcopy, ['--only-keep-debug', library, debug]);
  runCommand(objcopy, [
    '--strip-all',
    '--add-gnu-debuglink=$debug',
    library,
  ]);
  final a = buildId(readelf, library);
  final b = buildId(readelf, debug);
  if (a == null || a != b) {
    throw Exception('marmot_flutter: build-id missing or mismatched: $a vs $b');
  }
  return debug;
}

class PrecompileBinaries {
  PrecompileBinaries({
    required this.privateKey,
    required this.githubToken,
    required this.repositorySlug,
    required this.manifestDir,
    required this.targets,
    this.androidSdkLocation,
    this.androidNdkVersion,
    this.androidMinSdkVersion,
    this.tempDir,
    this.glibcVersion,
  });

  final PrivateKey privateKey;
  final String githubToken;
  final RepositorySlug repositorySlug;
  final String manifestDir;
  final List<Target> targets;
  final String? androidSdkLocation;
  final String? androidNdkVersion;
  final int? androidMinSdkVersion;
  final String? tempDir;
  final String? glibcVersion;

  // marmot_flutter: gzip precompiled assets; the signature covers the compressed bytes.
  static String fileName(Target target, String name) {
    return '${target.rust}_$name.gz';
  }

  static String signatureFileName(Target target, String name) {
    return '${target.rust}_$name.gz.sig';
  }

  Future<void> run() async {
    final crateInfo = CrateInfo.load(manifestDir);

    final targets = List.of(this.targets);
    if (targets.isEmpty) {
      targets.addAll([
        ...Target.buildableTargets(),
        if (androidSdkLocation != null) ...Target.androidTargets(),
      ]);
    }

    _log.info('Precompiling binaries for $targets');

    final hash = CrateHash.compute(manifestDir);
    _log.info('Computed crate hash: $hash');

    final String tagName = 'precompiled_$hash';

    final github = GitHub(auth: Authentication.withToken(githubToken));
    final repo = github.repositories;
    final release = await _getOrCreateRelease(
      repo: repo,
      tagName: tagName,
      packageName: crateInfo.packageName,
      hash: hash,
    );

    final tempDir = this.tempDir != null
        ? Directory(this.tempDir!)
        : Directory.systemTemp.createTempSync('precompiled_');

    tempDir.createSync(recursive: true);

    final crateOptions = CargokitCrateOptions.load(manifestDir: manifestDir);

    final buildEnvironment = BuildEnvironment(
      configuration: BuildConfiguration.release,
      crateOptions: crateOptions,
      targetTempDir: tempDir.path,
      manifestDir: manifestDir,
      crateInfo: crateInfo,
      isAndroid: androidSdkLocation != null,
      androidSdkPath: androidSdkLocation,
      androidNdkVersion: androidNdkVersion,
      androidMinSdkVersion: androidMinSdkVersion,
      glibcVersion: glibcVersion,
    );

    final rustup = Rustup();

    for (final target in targets) {
      final artifactNames = getArtifactNames(
        target: target,
        libraryName: crateInfo.packageName,
        remote: true,
      );

      if (artifactNames.every((name) {
        final fileName = PrecompileBinaries.fileName(target, name);
        return (release.assets ?? []).any((e) => e.name == fileName);
      })) {
        _log.info("All artifacts for $target already exist - skipping");
        continue;
      }

      _log.info('Building for $target');

      final builder = RustBuilder(
        target: target,
        environment: buildEnvironment,
      );
      builder.prepare(rustup);
      final res = await builder.build();

      final assets = <CreateReleaseAsset>[];
      for (final name in artifactNames) {
        final file = File(path.join(res, name));
        if (!file.existsSync()) {
          throw Exception('Missing artifact: ${file.path}');
        }

        // marmot_flutter: split debug info and strip ELF artifacts when OBJCOPY is set.
        final objcopy = Platform.environment['OBJCOPY'];
        if (objcopy != null && name.endsWith('.so')) {
          final debug = await splitDebugInfo(
            objcopy: objcopy,
            library: file.path,
          );
          assets.add(CreateReleaseAsset(
            name: '${target.rust}_$name.debug',
            contentType: "application/octet-stream",
            assetData: File(debug).readAsBytesSync(),
          ));
        }

        // marmot_flutter: gzip precompiled assets; the signature covers the compressed bytes.
        final data = Uint8List.fromList(gzip.encode(file.readAsBytesSync()));
        final create = CreateReleaseAsset(
          name: PrecompileBinaries.fileName(target, name),
          contentType: "application/octet-stream",
          assetData: data,
        );
        final signature = sign(privateKey, data);
        final signatureCreate = CreateReleaseAsset(
          name: signatureFileName(target, name),
          contentType: "application/octet-stream",
          assetData: signature,
        );
        bool verified = verify(public(privateKey), data, signature);
        if (!verified) {
          throw Exception('Signature verification failed');
        }
        assets.add(create);
        assets.add(signatureCreate);
      }
      _log.info('Uploading assets: ${assets.map((e) => e.name)}');
      for (final asset in assets) {
        // This seems to be failing on CI so do it one by one
        int retryCount = 0;
        while (true) {
          try {
            await repo.uploadReleaseAssets(release, [asset]);
            break;
          } on Exception catch (e) {
            if (retryCount == 10) {
              rethrow;
            }
            ++retryCount;
            _log.shout(
              'Upload failed (attempt $retryCount, will retry): ${e.toString()}',
            );
            await Future.delayed(Duration(seconds: 2));
          }
        }
      }
    }

    // marmot_flutter: keep the build output when --temp-dir was given; CI
    // checks the stripped .so after this step.
    if (this.tempDir == null) {
      _log.info('Cleaning up');
      tempDir.deleteSync(recursive: true);
    }
  }

  Future<Release> _getOrCreateRelease({
    required RepositoriesService repo,
    required String tagName,
    required String packageName,
    required String hash,
  }) async {
    Release release;
    try {
      _log.info('Fetching release $tagName');
      release = await repo.getReleaseByTagName(repositorySlug, tagName);
    } on ReleaseNotFound {
      _log.info('Release not found - creating release $tagName');
      release = await repo.createRelease(
        repositorySlug,
        CreateRelease.from(
          tagName: tagName,
          name: 'Precompiled binaries ${hash.substring(0, 8)}',
          targetCommitish: null,
          isDraft: false,
          isPrerelease: false,
          body: 'Precompiled binaries for crate $packageName, '
              'crate hash $hash.',
        ),
      );
    }
    return release;
  }
}
