part of '../kw_amap_base.dart';

/// 高德开放平台 api key 配置。
///
/// 申请 key 请到高德开放平台官网：https://lbs.amap.com/
class AMapApiKey {
  /// iOS 平台的 key。
  final String? iosKey;

  /// Android 平台的 key。
  final String? androidKey;

  /// 构造 AMapKeyConfig。
  ///
  /// [iosKey] iOS 平台的 key。
  ///
  /// [androidKey] Android 平台的 key。
  const AMapApiKey({this.iosKey, this.androidKey});

  dynamic toMap() {
    final Map<String, dynamic> json = <String, dynamic>{};

    void addIfPresent(String fieldName, dynamic value) {
      if (value != null) {
        json[fieldName] = value;
      }
    }

    addIfPresent('androidKey', androidKey);
    addIfPresent('iosKey', iosKey);
    return json;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (runtimeType != other.runtimeType) return false;
    final AMapApiKey typedOther = other as AMapApiKey;
    return androidKey == typedOther.androidKey && iosKey == typedOther.iosKey;
  }

  @override
  int get hashCode => Object.hash(androidKey, iosKey);

  @override
  String toString() {
    return 'AMapApiKey(androidKey: $androidKey, iosKey: $iosKey)';
  }
}
