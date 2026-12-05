// marmot_flutter: tests for patch 4 (split debug info, then strip).
// Needs OBJCOPY pointing at llvm-objcopy (rustup's llvm-tools has one), so
// it skips without it.
import 'dart:io';

import 'package:build_tool/src/precompile_binaries.dart';
import 'package:path/path.dart' as path;
import 'package:test/test.dart';

void main() {
  final objcopy = Platform.environment['OBJCOPY'];
  final readobj = objcopy?.replaceFirst(RegExp(r'objcopy$'), 'readobj');
  final skip = objcopy == null ? 'OBJCOPY not set' : false;
  late Directory dir;

  setUp(() => dir = Directory.systemTemp.createTempSync('split_debug_'));
  tearDown(() => dir.deleteSync(recursive: true));

  // A small ELF with an allocated GNU build-id note, like a linked .so.
  String elf({required bool withBuildId}) {
    final blob = File(path.join(dir.path, 'blob'))..writeAsStringSync('hi');
    final note = File(path.join(dir.path, 'note'))
      ..writeAsBytesSync([
        4, 0, 0, 0, 8, 0, 0, 0, 3, 0, 0, 0, 0x47, 0x4e, 0x55, 0, //
        1, 2, 3, 4, 5, 6, 7, 8,
      ]);
    final out = path.join(dir.path, 'libx.so');
    final res = Process.runSync(objcopy!, [
      '-I', 'binary', '-O', 'elf64-x86-64', //
      if (withBuildId) ...[
        '--add-section',
        '.note.gnu.build-id=${note.path}',
        '--set-section-flags',
        '.note.gnu.build-id=alloc,readonly',
      ],
      blob.path, out,
    ]);
    expect(res.exitCode, 0, reason: '${res.stderr}');
    return out;
  }

  test('splits, strips and keeps the build-id', skip: skip, () async {
    final lib = elf(withBuildId: true);
    final debug = await splitDebugInfo(objcopy: objcopy!, library: lib);
    expect(debug, '$lib.debug');
    expect(File(debug).existsSync(), isTrue);
    expect(buildId(readobj!, lib), '0102030405060708');
    expect(buildId(readobj, debug), '0102030405060708');
    final sections =
        Process.runSync(readobj, ['--elf-output-style=GNU', '-S', lib]).stdout
            as String;
    expect(sections, contains('.gnu_debuglink'));
  });

  test('throws without a build-id', skip: skip, () async {
    final lib = elf(withBuildId: false);
    await expectLater(
      splitDebugInfo(objcopy: objcopy!, library: lib),
      throwsA(predicate((e) => '$e'.contains(
          'marmot_flutter: build-id missing or mismatched: null vs null'))),
    );
  });
}
