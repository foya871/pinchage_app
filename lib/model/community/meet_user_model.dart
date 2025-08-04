import 'package:json2dart_safe/json2dart.dart';

class MeetUserModel {
  String? acceptFetish;
  int? age;
  double? authScore;
  int? bu;
  String? bust;
  bool? certVip;
  String? cityName;
  String? createdAt;
  ExtraItemPrice? extraItemPrice;
  int? heightNum;
  bool? indemnity;
  double? indemnityPrice;
  String? info;
  int? lockNum;
  String? logo;
  int? meetType;
  int? meetUserId;
  String? meetUserType;
  double? monthPrice;
  String? nickName;
  double? nightPrice;
  int? nurtureStatus;
  double? price;
  String? provinceName;
  List<String>? serviceTags;
  int? status;
  TimePrice? timePrice;
  bool? videoCert;

  MeetUserModel({
    acceptFetish,
    age,
    authScore,
    bu,
    bust,
    certVip,
    cityName,
    createdAt,
    extraItemPrice,
    heightNum,
    indemnity,
    indemnityPrice,
    info,
    lockNum,
    logo,
    meetType,
    meetUserId,
    meetUserType,
    monthPrice,
    nickName,
    nightPrice,
    nurtureStatus,
    price,
    provinceName,
    serviceTags,
    status,
    timePrice,
    videoCert,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('acceptFetish', acceptFetish)
      ..put('age', age)
      ..put('authScore', authScore)
      ..put('bu', bu)
      ..put('bust', bust)
      ..put('certVip', certVip)
      ..put('cityName', cityName)
      ..put('createdAt', createdAt)
      ..put('extraItemPrice', extraItemPrice?.toJson())
      ..put('heightNum', heightNum)
      ..put('indemnity', indemnity)
      ..put('indemnityPrice', indemnityPrice)
      ..put('info', info)
      ..put('lockNum', lockNum)
      ..put('logo', logo)
      ..put('meetType', meetType)
      ..put('meetUserId', meetUserId)
      ..put('meetUserType', meetUserType)
      ..put('monthPrice', monthPrice)
      ..put('nickName', nickName)
      ..put('nightPrice', nightPrice)
      ..put('nurtureStatus', nurtureStatus)
      ..put('price', price)
      ..put('provinceName', provinceName)
      ..put('serviceTags', serviceTags)
      ..put('status', status)
      ..put('timePrice', timePrice?.toJson())
      ..put('videoCert', videoCert);
  }

  MeetUserModel.fromJson(Map<String, dynamic> json) {
    acceptFetish = json.asString('acceptFetish');
    age = json.asInt('age');
    authScore = json.asDouble('authScore');
    bu = json.asInt('bu');
    bust = json.asString('bust');
    certVip = json.asBool('certVip');
    cityName = json.asString('cityName');
    createdAt = json.asString('createdAt');
    extraItemPrice = json.asBean('extraItemPrice',
        (v) => ExtraItemPrice.fromJson(Map<String, dynamic>.from(v)));
    heightNum = json.asInt('heightNum');
    indemnity = json.asBool('indemnity');
    indemnityPrice = json.asDouble('indemnityPrice');
    info = json.asString('info');
    lockNum = json.asInt('lockNum');
    logo = json.asString('logo');
    meetType = json.asInt('meetType');
    meetUserId = json.asInt('meetUserId');
    meetUserType = json.asString('meetUserType');
    monthPrice = json.asDouble('monthPrice');
    nickName = json.asString('nickName');
    nightPrice = json.asDouble('nightPrice');
    nurtureStatus = json.asInt('nurtureStatus');
    price = json.asDouble('price');
    provinceName = json.asString('provinceName');
    serviceTags = json.asList<String>('serviceTags', null);
    status = json.asInt('status');
    timePrice = json.asBean(
        'timePrice', (v) => TimePrice.fromJson(Map<String, dynamic>.from(v)));
    videoCert = json.asBool('videoCert');
  }

  static MeetUserModel toBean(Map<String, dynamic> json) =>
      MeetUserModel.fromJson(json);
}

class ExtraItemPrice {
  int? additionalProp1;
  int? additionalProp2;
  int? additionalProp3;

  ExtraItemPrice({
    additionalProp1,
    additionalProp2,
    additionalProp3,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('additionalProp1', additionalProp1)
      ..put('additionalProp2', additionalProp2)
      ..put('additionalProp3', additionalProp3);
  }

  ExtraItemPrice.fromJson(Map<String, dynamic> json) {
    additionalProp1 = json.asInt('additionalProp1');
    additionalProp2 = json.asInt('additionalProp2');
    additionalProp3 = json.asInt('additionalProp3');
  }
}

class TimePrice {
  int? additionalProp1;
  int? additionalProp2;
  int? additionalProp3;

  TimePrice({
    additionalProp1,
    additionalProp2,
    additionalProp3,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('additionalProp1', additionalProp1)
      ..put('additionalProp2', additionalProp2)
      ..put('additionalProp3', additionalProp3);
  }

  TimePrice.fromJson(Map<String, dynamic> json) {
    additionalProp1 = json.asInt('additionalProp1');
    additionalProp2 = json.asInt('additionalProp2');
    additionalProp3 = json.asInt('additionalProp3');
  }
}
