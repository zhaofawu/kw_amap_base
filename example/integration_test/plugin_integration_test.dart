import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kw_amap_base/kw_amap_base.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('base API can be used in a Flutter app', (
    WidgetTester tester,
  ) async {
    final bounds = LatLngBounds(
      southwest: const LatLng(30, 120),
      northeast: const LatLng(40, 130),
    );

    expect(bounds.contains(const LatLng(31, 121)), isTrue);
  });
}
