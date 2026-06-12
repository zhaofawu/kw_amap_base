# kw_amap_base

高德开放平台 Flutter 基础依赖库，升级自官方 `amap_flutter_base` 3.0.0。

该包提供高德 Flutter 插件共用的数据模型、API key 配置、隐私合规声明、经纬度矩形、POI、定位对象和坐标工具方法。

## Usage

```dart
import 'package:kw_amap_base/kw_amap_base.dart';

const apiKey = AMapApiKey(
  androidKey: 'your-android-key',
  iosKey: 'your-ios-key',
);

final distance = AMapTools.distanceBetween(
  const LatLng(30.0, 120.0),
  const LatLng(31.0, 121.0),
);
```

迁移旧文件名引用时，也可以使用兼容入口：

```dart
import 'package:kw_amap_base/amap_flutter_base.dart';
```

## License

MIT
