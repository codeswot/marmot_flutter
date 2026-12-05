import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('package_is_marmot_flutter', () {
    expect(
      File('pubspec.yaml').readAsStringSync(),
      contains('name: marmot_flutter\n'),
    );
    expect(File('lib/marmot_flutter.dart').existsSync(), isTrue);
    expect(File('lib/marmot_dart.dart').existsSync(), isFalse);
  });
}
