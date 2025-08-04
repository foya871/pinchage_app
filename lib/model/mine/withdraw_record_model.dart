import 'package:json2dart_safe/json2dart.dart';

class WithdrawRecordModel {
  String? accountNo;
  String? chCode;
  String? completeTime;
  String? createdAt;
  String? device;
  String? deviceId;
  String? ip;
  String? mobileNo;
  double? money;
  double? moneyAdmin;
  String? msg;
  String? nickName;
  String? oid;
  int? operateId;
  String? operateName;
  int? payType;
  double? plaMoney;
  int? platformId;
  String? platformName;
  int? purType;
  double? ratio;
  double? realityMoney;
  String? receiptName;
  int? status;
  String? tradeNo;
  String? updatedAt;
  String? usdtUrl;
  int? userId;
  int? verifyStatus;
  int? withdrawSource;

  WithdrawRecordModel({
    this.accountNo,
    this.chCode,
    this.completeTime,
    this.createdAt,
    this.device,
    this.deviceId,
    this.ip,
    this.mobileNo,
    this.money,
    this.moneyAdmin,
    this.msg,
    this.nickName,
    this.oid,
    this.operateId,
    this.operateName,
    this.payType,
    this.plaMoney,
    this.platformId,
    this.platformName,
    this.purType,
    this.ratio,
    this.realityMoney,
    this.receiptName,
    this.status,
    this.tradeNo,
    this.updatedAt,
    this.usdtUrl,
    this.userId,
    this.verifyStatus,
    this.withdrawSource,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('accountNo', accountNo)
      ..put('chCode', chCode)
      ..put('completeTime', completeTime)
      ..put('createdAt', createdAt)
      ..put('device', device)
      ..put('deviceId', deviceId)
      ..put('ip', ip)
      ..put('mobileNo', mobileNo)
      ..put('money', money)
      ..put('moneyAdmin', moneyAdmin)
      ..put('msg', msg)
      ..put('nickName', nickName)
      ..put('oid', oid)
      ..put('operateId', operateId)
      ..put('operateName', operateName)
      ..put('payType', payType)
      ..put('plaMoney', plaMoney)
      ..put('platformId', platformId)
      ..put('platformName', platformName)
      ..put('purType', purType)
      ..put('ratio', ratio)
      ..put('realityMoney', realityMoney)
      ..put('receiptName', receiptName)
      ..put('status', status)
      ..put('tradeNo', tradeNo)
      ..put('updatedAt', updatedAt)
      ..put('usdtUrl', usdtUrl)
      ..put('userId', userId)
      ..put('verifyStatus', verifyStatus)
      ..put('withdrawSource', withdrawSource);
  }

  WithdrawRecordModel.fromJson(Map<String, dynamic> json) {
    accountNo = json.asString('accountNo');
    chCode = json.asString('chCode');
    completeTime = json.asString('completeTime');
    createdAt = json.asString('createdAt');
    device = json.asString('device');
    deviceId = json.asString('deviceId');
    ip = json.asString('ip');
    mobileNo = json.asString('mobileNo');
    money = json.asDouble('money');
    moneyAdmin = json.asDouble('moneyAdmin');
    msg = json.asString('msg');
    nickName = json.asString('nickName');
    oid = json.asString('oid');
    operateId = json.asInt('operateId');
    operateName = json.asString('operateName');
    payType = json.asInt('payType');
    plaMoney = json.asDouble('plaMoney');
    platformId = json.asInt('platformId');
    platformName = json.asString('platformName');
    purType = json.asInt('purType');
    ratio = json.asDouble('ratio');
    realityMoney = json.asDouble('realityMoney');
    receiptName = json.asString('receiptName');
    status = json.asInt('status');
    tradeNo = json.asString('tradeNo');
    updatedAt = json.asString('updatedAt');
    usdtUrl = json.asString('usdtUrl');
    userId = json.asInt('userId');
    verifyStatus = json.asInt('verifyStatus');
    withdrawSource = json.asInt('withdrawSource');
  }

  static WithdrawRecordModel toBean(Map<String, dynamic> json) =>
      WithdrawRecordModel.fromJson(json);
}
