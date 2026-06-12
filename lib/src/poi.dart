part of '../kw_amap_base.dart';

/// POI。
class AMapPoi {
  /// 唯一标识符。
  final String? id;

  /// POI 的名称。
  final String? name;

  /// 经纬度。
  final LatLng? latLng;

  AMapPoi({this.id, this.name, this.latLng});

  dynamic toJson() {
    final Map<String, dynamic> json = <String, dynamic>{};

    void addIfPresent(String fieldName, dynamic value) {
      if (value != null) {
        json[fieldName] = value;
      }
    }

    addIfPresent('id', id);
    addIfPresent('name', name);
    addIfPresent('latLng', latLng?.toJson());
    return json;
  }

  static AMapPoi? fromJson(dynamic json) {
    if (json == null) {
      return null;
    }
    final Map<dynamic, dynamic> map = json as Map<dynamic, dynamic>;
    return AMapPoi(
      id: map['id'] as String?,
      name: map['name'] as String?,
      latLng: LatLng.fromJson(map['latLng'])!,
    );
  }

  @override
  String toString() {
    return 'TouchPOI(id: $id, name: $name, latlng: $latLng)';
  }
}
