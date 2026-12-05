import 'package:flutter_test/flutter_test.dart';
import 'package:marmot_flutter/marmot_flutter.dart';

void main() {
  test('a sync function called before RustLib.init throws StateError', () {
    expect(marmotDeploymentNeutral, throwsStateError);
  });
}
