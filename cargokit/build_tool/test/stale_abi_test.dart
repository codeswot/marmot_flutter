// marmot_flutter: tests for patch 9 (a Gradle build leaves only the ABIs it
// built in the output directory).
import 'dart:io';

import 'package:build_tool/src/build_gradle.dart';
import 'package:build_tool/src/target.dart';
import 'package:path/path.dart' as path;
import 'package:test/test.dart';

void main() {
  late Directory out;
  setUp(() => out = Directory.systemTemp.createTempSync('stale_abi'));
  tearDown(() => out.deleteSync(recursive: true));

  File lib(String abi) =>
      File(path.join(out.path, abi, 'libmarmot_flutter.so'))
        ..createSync(recursive: true);

  test('removes ABIs the build did not ask for', () {
    for (final abi in ['arm64-v8a', 'armeabi-v7a', 'x86', 'x86_64']) {
      lib(abi);
    }
    removeStaleAbis(out.path, [Target.forFlutterName('android-arm64')!]);
    expect(
      out.listSync().map((e) => path.basename(e.path)),
      ['arm64-v8a'],
    );
  });

  test('keeps every requested ABI and anything that is not an ABI', () {
    lib('arm64-v8a');
    lib('x86_64');
    File(path.join(out.path, 'other.txt')).createSync();
    removeStaleAbis(out.path, [
      Target.forFlutterName('android-arm64')!,
      Target.forFlutterName('android-x64')!,
    ]);
    expect(
      out.listSync().map((e) => path.basename(e.path)).toSet(),
      {'arm64-v8a', 'x86_64', 'other.txt'},
    );
  });

  test('tolerates a missing output directory', () {
    out.deleteSync(recursive: true);
    removeStaleAbis(out.path, [Target.forFlutterName('android-arm64')!]);
    out.createSync(); // for tearDown
  });
}
