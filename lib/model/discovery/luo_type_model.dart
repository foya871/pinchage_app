import 'package:json2dart_safe/json2dart.dart';

class LuoTypeModel {
  int? classify;
  String? createdAt;
  String? id;
  int? sortNum;
  bool? status;
  String? typeName;
  String? updatedAt;

  LuoTypeModel({
    this.classify,
    this.createdAt,
    this.id,
    this.sortNum,
    this.status,
    this.typeName,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classify', this.classify)
      ..put('createdAt', this.createdAt)
      ..put('id', this.id)
      ..put('sortNum', this.sortNum)
      ..put('status', this.status)
      ..put('typeName', this.typeName)
      ..put('updatedAt', this.updatedAt);
  }

  LuoTypeModel.fromJson(Map<String, dynamic> json) {
    this.classify = json.asInt('classify');
    this.createdAt = json.asString('createdAt');
    this.id = json.asString('id');
    this.sortNum = json.asInt('sortNum');
    this.status = json.asBool('status');
    this.typeName = json.asString('typeName');
    this.updatedAt = json.asString('updatedAt');
  }

  static LuoTypeModel toBean(Map<String, dynamic> json) =>
      LuoTypeModel.fromJson(json);
}
