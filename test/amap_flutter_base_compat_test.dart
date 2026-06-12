import 'package:flutter_test/flutter_test.dart';
import 'package:kw_amap_base/amap_flutter_base.dart';

void main() {
  test('legacy entrypoint exports the base API', () {
    expect(
      const AMapApiKey(androidKey: 'android-key').toMap(),
      <String, dynamic>{'androidKey': 'android-key'},
    );
  });
}
