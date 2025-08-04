import 'package:json2dart_safe/json2dart.dart';

class IncomeDetailModel{
  int? amount;
  int? buyerId;
  String? buyerNickName;
  String? createdAt;
  int? gold;
  String? id;
  String? meetNickName;
  int? meetUserId;
  int? source;
  String? tradeNo;
  int? userId;
  int? dynamicId;
  String? nickName;
  String? updatedAt;

  IncomeDetailModel({
    this.buyerId,
    this.buyerNickName,
    this.createdAt,
    this.gold,
    this.id,
    this.meetNickName,
    this.meetUserId,
    this.source,
    this.tradeNo,
    this.updatedAt,
    this.userId,
    this.amount,
    this.dynamicId,
    this.nickName,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('buyerId',buyerId)
      ..put('buyerNickName',buyerNickName)
      ..put('createdAt',createdAt)
      ..put('gold',gold)
      ..put('id',id)
      ..put('meetNickName',meetNickName)
      ..put('meetUserId',meetUserId)
      ..put('source',source)
      ..put('tradeNo',tradeNo)
      ..put('updatedAt',updatedAt)
      ..put('userId',userId)
      ..put('amount',amount)
      ..put('dynamicId',dynamicId)
      ..put('nickName',nickName);
  }

  IncomeDetailModel.fromJson(Map<String, dynamic> json) {
    buyerId=json.asInt('buyerId');
    buyerNickName=json.asString('buyerNickName');
    createdAt=json.asString('createdAt');
    gold=json.asInt('gold');
    id=json.asString('id');
    meetNickName=json.asString('meetNickName');
    meetUserId=json.asInt('meetUserId');
    source=json.asInt('source');
    tradeNo=json.asString('tradeNo');
    updatedAt=json.asString('updatedAt');
    userId=json.asInt('userId');
    amount=json.asInt('amount');
    dynamicId=json.asInt('dynamicId');
    nickName=json.asString('nickName');
  }

  static IncomeDetailModel toBean(Map<String, dynamic> json) => IncomeDetailModel.fromJson(json);
}