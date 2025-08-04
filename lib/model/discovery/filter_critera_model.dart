import 'package:json2dart_safe/json2dart.dart';

class FilterCriteriaModel {
  List<HotCity>? hotCity;
  List<PriceRange>? priceRange;
  List<HeightRange>? heightRange;
  List<UserTags>? userTags;

  FilterCriteriaModel({
    this.hotCity,
    this.priceRange,
    this.heightRange,
    this.userTags,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('hotCity', this.hotCity?.map((v) => v.toJson()).toList())
      ..put('priceRange', this.priceRange?.map((v) => v.toJson()).toList())
      ..put('heightRange', this.heightRange?.map((v) => v.toJson()).toList())
      ..put('userTags', this.userTags?.map((v) => v.toJson()).toList());
  }

  FilterCriteriaModel.fromJson(Map<String, dynamic> json) {
    this.hotCity = json.asList<HotCity>('hotCity', (v) => HotCity.fromJson(v));
    this.priceRange =
        json.asList<PriceRange>('priceRange', (v) => PriceRange.fromJson(v));
    this.heightRange =
        json.asList<HeightRange>('heightRange', (v) => HeightRange.fromJson(v));
    this.userTags =
        json.asList<UserTags>('userTags', (v) => UserTags.fromJson(v));
  }

  static FilterCriteriaModel toBean(Map<String, dynamic> json) =>
      FilterCriteriaModel.fromJson(json);
}

class HotCity {
  String? id;
  int? distinctId;
  String? name;
  int? parentId;
  String? parentName;
  String? parentCode;
  String? initial;
  String? initials;
  String? pinyin;
  String? suffix;
  String? code;
  int? sortNum;
  bool? isHot;
  String? createdAt;
  String? updatedAt;

  HotCity({
    this.id,
    this.distinctId,
    this.name,
    this.parentId,
    this.parentName,
    this.parentCode,
    this.initial,
    this.initials,
    this.pinyin,
    this.suffix,
    this.code,
    this.sortNum,
    this.isHot,
    this.createdAt,
    this.updatedAt,
  });

  Map<dynamic, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('distinctId', this.distinctId)
      ..put('name', this.name)
      ..put('parentId', this.parentId)
      ..put('parentName', this.parentName)
      ..put('parentCode', this.parentCode)
      ..put('initial', this.initial)
      ..put('initials', this.initials)
      ..put('pinyin', this.pinyin)
      ..put('suffix', this.suffix)
      ..put('code', this.code)
      ..put('sortNum', this.sortNum)
      ..put('isHot', this.isHot)
      ..put('createdAt', this.createdAt)
      ..put('updatedAt', this.updatedAt);
  }

  HotCity.fromJson(Map<dynamic, dynamic> json) {
    this.id = json.asString('id');
    this.distinctId = json.asInt('distinctId');
    this.name = json.asString('name');
    this.parentId = json.asInt('parentId');
    this.parentName = json.asString('parentName');
    this.parentCode = json.asString('parentCode');
    this.initial = json.asString('initial');
    this.initials = json.asString('initials');
    this.pinyin = json.asString('pinyin');
    this.suffix = json.asString('suffix');
    this.code = json.asString('code');
    this.sortNum = json.asInt('sortNum');
    this.isHot = json.asBool('isHot');
    this.createdAt = json.asString('createdAt');
    this.updatedAt = json.asString('updatedAt');
  }
}

class PriceRange {
  int? startPrice;
  int? endPrice;

  PriceRange({
    this.startPrice,
    this.endPrice,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('startPrice', this.startPrice)
      ..put('endPrice', this.endPrice);
  }

  PriceRange.fromJson(Map<dynamic, dynamic> json) {
    this.startPrice = json.asInt('startPrice');
    this.endPrice = json.asInt('endPrice');
  }
}

class HeightRange {
  int? startHeight;
  int? endHeight;

  HeightRange({
    this.startHeight,
    this.endHeight,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('startHeight', this.startHeight)
      ..put('endHeight', this.endHeight);
  }

  HeightRange.fromJson(Map<dynamic, dynamic> json) {
    this.startHeight = json.asInt('startHeight');
    this.endHeight = json.asInt('endHeight');
  }
}

class UserTags {
  String? tagName;
  int? type;

  UserTags({
    this.tagName,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('tagName', this.tagName)
      ..put('type', this.type);
  }

  UserTags.fromJson(Map<dynamic, dynamic> json) {
    this.tagName = json.asString('tagName');
    this.type = json.asInt('type');
  }
}
