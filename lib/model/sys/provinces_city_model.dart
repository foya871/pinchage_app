import 'package:json2dart_safe/json2dart.dart';
import 'package:pinchage_app/model/community/city_model.dart';

class ProvincesCityModel {
  List<CityModel>? listHot;
  List<CityModel>? listRegion;

  ProvincesCityModel({
    this.listHot,
    this.listRegion,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('listHot', this.listHot?.map((v) => v.toJson()).toList())
      ..put('listRegion', this.listRegion?.map((v) => v.toJson()).toList());
  }

  ProvincesCityModel.fromJson(Map<String, dynamic> json) {
    listHot = json.asList<CityModel>(
        'listHot', (v) => CityModel.fromJson(Map<String, dynamic>.from(v)));
    listRegion = json.asList<CityModel>(
        'listRegion', (v) => CityModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static ProvincesCityModel toBean(Map<String, dynamic> json) =>
      ProvincesCityModel.fromJson(json);
}
