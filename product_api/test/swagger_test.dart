import 'package:test/test.dart';

import '../routes/swagger_spc.dart';

void main() {
  test('swagger controller is available', () {
    expect(SwaggerController, isNotNull);
  });
}
