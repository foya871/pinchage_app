import 'package:json2dart_safe/json2dart.dart';
import 'package:get/get.dart';

class PrivateCustomModel {
  String? id;
  int? privateId;
  int? privateType;
  int? userId;
  String? nickName;
  String? logo;
  String? title;
  String? province;
  String? city;
  String? address;
  String? consumption;
  String? instructions;
  String? information;
  int? price;
  RxInt? status;
  String? endTime;
  String? brokerId;
  String? brokerName;
  String? brokerLogo;
  String? endType;
  String? endAt;
  String? tradeNo;
  bool? backMoney;
  String? notPass;
  String? bgUserId;
  String? bgUserName;
  bool? featured;
  String? createdAt;
  String? updatedAt;

  PrivateCustomModel({
    this.id,
    this.privateId,
    this.privateType,
    this.userId,
    this.nickName,
    this.logo,
    this.title,
    this.province,
    this.city,
    this.address,
    this.consumption,
    this.instructions,
    this.information,
    this.price,
    this.status,
    this.endTime,
    this.brokerId,
    this.brokerName,
    this.brokerLogo,
    this.endType,
    this.endAt,
    this.tradeNo,
    this.backMoney,
    this.notPass,
    this.bgUserId,
    this.bgUserName,
    this.featured,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('privateId', privateId)
      ..put('privateType', privateType)
      ..put('userId', userId)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('title', title)
      ..put('province', province)
      ..put('city', city)
      ..put('address', address)
      ..put('consumption', consumption)
      ..put('instructions', instructions)
      ..put('information', information)
      ..put('price', price)
      ..put('status', status?.value) // 访问 value 属性
      ..put('endTime', endTime)
      ..put('brokerId', brokerId)
      ..put('brokerName', brokerName)
      ..put('brokerLogo', brokerLogo)
      ..put('endType', endType)
      ..put('endAt', endAt)
      ..put('tradeNo', tradeNo)
      ..put('backMoney', backMoney)
      ..put('notPass', notPass)
      ..put('bgUserId', bgUserId)
      ..put('bgUserName', bgUserName)
      ..put('featured', featured)
      ..put('createdAt', createdAt)
      ..put('updatedAt', updatedAt);
  }

  PrivateCustomModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    privateId = json.asInt('privateId');
    privateType = json.asInt('privateType');
    userId = json.asInt('userId');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    title = json.asString('title');
    province = json.asString('province');
    city = json.asString('city');
    address = json.asString('address');
    consumption = json.asString('consumption');
    instructions = json.asString('instructions');
    information = json.asString('information');
    price = json.asInt('price');
    status = json.asInt('status').obs; // 使用 .obs 创建响应式变量
    endTime = json.asString('endTime');
    brokerId = json.asString('brokerId');
    brokerName = json.asString('brokerName');
    brokerLogo = json.asString('brokerLogo');
    endType = json.asString('endType');
    endAt = json.asString('endAt');
    tradeNo = json.asString('tradeNo');
    backMoney = json.asBool('backMoney');
    notPass = json.asString('notPass');
    bgUserId = json.asString('bgUserId');
    bgUserName = json.asString('bgUserName');
    featured = json.asBool('featured');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
  }

  static PrivateCustomModel toBean(Map<String, dynamic> json) =>
      PrivateCustomModel.fromJson(json);
}
