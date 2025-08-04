import 'package:json2dart_safe/json2dart.dart';

class ReleaseUser {
  int? broke;
  bool? certVip;
  int? fakeOrderNum;
  bool? indemnity;
  int? indemnityPrice;
  String? releaseLogo;
  String? releaseNickName;
  int? releaseNum;
  int? releaseUserId;

  ReleaseUser({
    this.broke,
    this.certVip,
    this.fakeOrderNum,
    this.indemnity,
    this.indemnityPrice,
    this.releaseLogo,
    this.releaseNickName,
    this.releaseNum,
    this.releaseUserId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('broke', this.broke)
      ..put('certVip', this.certVip)
      ..put('fakeOrderNum', this.fakeOrderNum)
      ..put('indemnity', this.indemnity)
      ..put('indemnityPrice', this.indemnityPrice)
      ..put('releaseLogo', this.releaseLogo)
      ..put('releaseNickName', this.releaseNickName)
      ..put('releaseNum', this.releaseNum)
      ..put('releaseUserId', this.releaseUserId);
  }

  ReleaseUser.fromJson(Map<String, dynamic> json) {
    this.broke = json.asInt('broke');
    this.certVip = json.asBool('certVip');
    this.fakeOrderNum = json.asInt('fakeOrderNum');
    this.indemnity = json.asBool('indemnity');
    this.indemnityPrice = json.asInt('indemnityPrice');
    this.releaseLogo = json.asString('releaseLogo');
    this.releaseNickName = json.asString('releaseNickName');
    this.releaseNum = json.asInt('releaseNum');
    this.releaseUserId = json.asInt('releaseUserId');
  }

  static ReleaseUser toBean(Map<String, dynamic> json) =>
      ReleaseUser.fromJson(json);
}
