import 'package:json2dart_safe/json2dart.dart';

class CouponCellModel {
  int? amount;
  String? checkinId;
  int? couponType;
  String? createTime;
  String? expireTime;
  String? giftId;
  String? id;
  String? source;
  int? status;
  String? updateTime;
  int? userId;
  int? validityPeriod;

  CouponCellModel({
    this.amount,
    this.checkinId,
    this.couponType,
    this.createTime,
    this.expireTime,
    this.giftId,
    this.id,
    this.source,
    this.status,
    this.updateTime,
    this.userId,
    this.validityPeriod,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('amount', this.amount)
      ..put('checkinId', this.checkinId)
      ..put('couponType', this.couponType)
      ..put('createTime', this.createTime)
      ..put('expireTime', this.expireTime)
      ..put('giftId', this.giftId)
      ..put('id', this.id)
      ..put('source', this.source)
      ..put('status', this.status)
      ..put('updateTime', this.updateTime)
      ..put('userId', this.userId)
      ..put('validityPeriod', this.validityPeriod);
  }

  CouponCellModel.fromJson(Map<String, dynamic> json) {
    this.amount = json.asInt('amount');
    this.checkinId = json.asString('checkinId');
    this.couponType = json.asInt('couponType');
    this.createTime = json.asString('createTime');
    this.expireTime = json.asString('expireTime');
    this.giftId = json.asString('giftId');
    this.id = json.asString('id');
    this.source = json.asString('source');
    this.status = json.asInt('status');
    this.updateTime = json.asString('updateTime');
    this.userId = json.asInt('userId');
    this.validityPeriod = json.asInt('validityPeriod');
  }

  static CouponCellModel toBean(Map<String, dynamic> json) =>
      CouponCellModel.fromJson(json);
}
