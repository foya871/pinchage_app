import 'package:json2dart_safe/json2dart.dart';

class RegionListModel {
  List<ListRegion>? listRegion;
  List<ListHot>? listHot;

  RegionListModel({
    this.listRegion,
    this.listHot,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('listRegion', this.listRegion?.map((v) => v.toJson()).toList())
      ..put('listHot', this.listHot?.map((v) => v.toJson()).toList());
  }

  RegionListModel.fromJson(Map<String, dynamic> json) {
    this.listRegion =
        json.asList<ListRegion>('listRegion', (v) => ListRegion.fromJson(v));
    this.listHot = json.asList<ListHot>('listHot', (v) => ListHot.fromJson(v));
  }

  static RegionListModel toBean(Map<String, dynamic> json) =>
      RegionListModel.fromJson(json);
}

class ListRegion {
  String? name;
  String? code;
  String? parentName;
  String? parentCode;
  String? initial;
  String? pinyin;
  String? suffix;
  String? isHot;

  ListRegion({
    this.name,
    this.code,
    this.parentName,
    this.parentCode,
    this.initial,
    this.pinyin,
    this.suffix,
    this.isHot,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('name', this.name)
      ..put('code', this.code)
      ..put('parentName', this.parentName)
      ..put('parentCode', this.parentCode)
      ..put('initial', this.initial)
      ..put('pinyin', this.pinyin)
      ..put('suffix', this.suffix)
      ..put('isHot', this.isHot);
  }

  ListRegion.fromJson(Map<dynamic, dynamic> json) {
    this.name = json.asString('name');
    this.code = json.asString('code');
    this.parentName = json.asString('parentName');
    this.parentCode = json.asString('parentCode');
    this.initial = json.asString('initial');
    this.pinyin = json.asString('pinyin');
    this.suffix = json.asString('suffix');
    this.isHot = json.asString('isHot');
  }
}

class ListHot {
  String? name;
  String? code;
  String? parentName;
  String? parentCode;
  String? initial;
  String? pinyin;
  String? suffix;
  String? isHot;

  ListHot({
    this.name,
    this.code,
    this.parentName,
    this.parentCode,
    this.initial,
    this.pinyin,
    this.suffix,
    this.isHot,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('name', this.name)
      ..put('code', this.code)
      ..put('parentName', this.parentName)
      ..put('parentCode', this.parentCode)
      ..put('initial', this.initial)
      ..put('pinyin', this.pinyin)
      ..put('suffix', this.suffix)
      ..put('isHot', this.isHot);
  }

  ListHot.fromJson(Map<dynamic, dynamic> json) {
    this.name = json.asString('name');
    this.code = json.asString('code');
    this.parentName = json.asString('parentName');
    this.parentCode = json.asString('parentCode');
    this.initial = json.asString('initial');
    this.pinyin = json.asString('pinyin');
    this.suffix = json.asString('suffix');
    this.isHot = json.asString('isHot');
  }
}
