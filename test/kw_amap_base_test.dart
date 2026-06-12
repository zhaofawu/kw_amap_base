import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kw_amap_base/kw_amap_base.dart';

void main() {
  test('AMapApiKey serializes present platform keys', () {
    const apiKey = AMapApiKey(androidKey: 'android-key', iosKey: 'ios-key');

    expect(apiKey.toMap(), <String, dynamic>{
      'androidKey': 'android-key',
      'iosKey': 'ios-key',
    });
    expect(
      apiKey,
      const AMapApiKey(androidKey: 'android-key', iosKey: 'ios-key'),
    );
    expect(
      apiKey.toString(),
      'AMapApiKey(androidKey: android-key, iosKey: ios-key)',
    );
  });

  test('AMapPrivacyStatement keeps nullable flags and default values', () {
    const defaults = AMapPrivacyStatement();
    const configured = AMapPrivacyStatement(
      hasContains: true,
      hasShow: true,
      hasAgree: false,
    );

    expect(defaults.toMap(), <String, dynamic>{
      'hasContains': false,
      'hasShow': false,
      'hasAgree': false,
    });
    expect(configured.toMap(), <String, dynamic>{
      'hasContains': true,
      'hasShow': true,
      'hasAgree': false,
    });
    expect(
      configured,
      const AMapPrivacyStatement(
        hasContains: true,
        hasShow: true,
        hasAgree: false,
      ),
    );
  });

  test('LatLng clamps latitude and normalizes longitude', () {
    const point = LatLng(120, 190);

    expect(point.latitude, 90);
    expect(point.longitude, -170);
    expect(point.toJson(), <double>[90, -170]);
    expect(LatLng.fromJson(<num>[90, -170]), point);
  });

  test('LatLngBounds serializes and checks containment', () {
    final bounds = LatLngBounds(
      southwest: const LatLng(30, 120),
      northeast: const LatLng(40, 130),
    );

    expect(bounds.toJson(), <dynamic>[
      <double>[30, 120],
      <double>[40, 130],
    ]);
    expect(bounds.contains(const LatLng(35, 125)), isTrue);
    expect(bounds.contains(const LatLng(20, 125)), isFalse);
  });

  test('LatLngBounds supports regions crossing longitude 180', () {
    final bounds = LatLngBounds(
      southwest: const LatLng(-10, 170),
      northeast: const LatLng(10, -170),
    );

    expect(bounds.contains(const LatLng(0, 175)), isTrue);
    expect(bounds.contains(const LatLng(0, -175)), isTrue);
    expect(bounds.contains(const LatLng(0, 0)), isFalse);
  });

  test('AMapLocation maps from and to json-compatible values', () {
    final location = AMapLocation.fromMap(<String, dynamic>{
      'provider': 'gps',
      'latLng': <num>[31.2, 121.5],
      'accuracy': 5,
      'altitude': 6,
      'bearing': 7,
      'speed': 8,
      'time': 9,
    });

    expect(location, isNotNull);
    expect(location!.latLng, const LatLng(31.2, 121.5));
    expect(location.toJson(), <String, dynamic>{
      'latlng': <double>[31.2, 121.5],
      'provider': 'gps',
      'accuracy': 5.0,
      'altitude': 6.0,
      'bearing': 7.0,
      'speed': 8.0,
      'time': 9,
    });
  });

  test('AMapPoi maps from and to json-compatible values', () {
    final poi = AMapPoi.fromJson(<String, dynamic>{
      'id': 'poi-id',
      'name': 'poi-name',
      'latLng': <num>[31.2, 121.5],
    });

    expect(poi, isNotNull);
    expect(poi!.toJson(), <String, dynamic>{
      'id': 'poi-id',
      'name': 'poi-name',
      'latLng': <double>[31.2, 121.5],
    });
    expect(
      poi.toString(),
      'TouchPOI(id: poi-id, name: poi-name, latlng: LatLng(31.2, 121.5))',
    );
  });

  test('AMapTools preserves geometry helpers', () {
    final polygon = <LatLng>[
      const LatLng(0, 0),
      const LatLng(0, 1),
      const LatLng(1, 1),
      const LatLng(1, 0),
    ];

    expect(AMapTools.calculateArea(polygon), greaterThan(0));
    expect(
      AMapTools.latLngIsInPolygon(const LatLng(0.5, 0.5), polygon),
      isTrue,
    );
    expect(polygon.length, 5);
    expect(
      AMapTools.distanceBetween(const LatLng(0, 0), const LatLng(0, 0)),
      0,
    );
    expect(
      AMapTools.getVerticalPointOnLine(
        const Offset(1, 1),
        Offset.zero,
        const Offset(2, 0),
      ),
      const Offset(1, 0),
    );
  });

  testWidgets('AMapUtil stores current device pixel ratio', (tester) async {
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(devicePixelRatio: 2.5),
        child: Builder(
          builder: (context) {
            AMapUtil.init(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(AMapUtil.devicePixelRatio, 2.5);
  });
}
