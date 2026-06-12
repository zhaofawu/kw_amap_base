import 'package:kw_amap_base/kw_amap_base.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const apiKey = AMapApiKey(androidKey: 'android-key', iosKey: 'ios-key');
    final distance = AMapTools.distanceBetween(
      const LatLng(30.0, 120.0),
      const LatLng(31.0, 121.0),
    ).toStringAsFixed(0);

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('kw_amap_base example')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Text('AMap base API ready'),
              Text('Keys: ${apiKey.toMap().keys.join(', ')}'),
              Text('Sample distance: ${distance}m'),
            ],
          ),
        ),
      ),
    );
  }
}
