import 'package:json2dart_safe/json2dart.dart';

class BrokerModel {
  int? broker;
  int? cashPledge;
  int? fakeOrderNum;
  bool? indemnity;
  String? logo;
  List<MeetUsers>? meetUsers;
  String? nickName;
  int? releaseNum;
  int? userId;

  BrokerModel({
    broker,
    cashPledge,
    fakeOrderNum,
    indemnity,
    logo,
    meetUsers,
    nickName,
    releaseNum,
    userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('broker', broker)
      ..put('cashPledge', cashPledge)
      ..put('fakeOrderNum', fakeOrderNum)
      ..put('indemnity', indemnity)
      ..put('logo', logo)
      ..put('meetUsers', meetUsers?.map((v) => v.toJson()).toList())
      ..put('nickName', nickName)
      ..put('releaseNum', releaseNum)
      ..put('userId', userId);
  }

  BrokerModel.fromJson(Map<String, dynamic> json) {
    broker = json.asInt('broker');
    cashPledge = json.asInt('cashPledge');
    fakeOrderNum = json.asInt('fakeOrderNum');
    indemnity = json.asBool('indemnity');
    logo = json.asString('logo');
    meetUsers = json.asList<MeetUsers>(
        'meetUsers', (v) => MeetUsers.fromJson(Map<String, dynamic>.from(v)));
    nickName = json.asString('nickName');
    releaseNum = json.asInt('releaseNum');
    userId = json.asInt('userId');
  }

  static BrokerModel toBean(Map<String, dynamic> json) =>
      BrokerModel.fromJson(json);
}

class MeetUsers {
  int? age;
  String? bust;
  bool? certVip;
  int? heightNum;
  bool? indemnity;
  String? logo;
  int? meetType;
  int? meetUserId;
  String? nickName;
  bool? videoCert;

  MeetUsers({
    age,
    bust,
    certVip,
    heightNum,
    indemnity,
    logo,
    meetType,
    meetUserId,
    nickName,
    videoCert,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('age', age)
      ..put('bust', bust)
      ..put('certVip', certVip)
      ..put('heightNum', heightNum)
      ..put('indemnity', indemnity)
      ..put('logo', logo)
      ..put('meetType', meetType)
      ..put('meetUserId', meetUserId)
      ..put('nickName', nickName)
      ..put('videoCert', videoCert);
  }

  MeetUsers.fromJson(Map<String, dynamic> json) {
    age = json.asInt('age');
    bust = json.asString('bust');
    certVip = json.asBool('certVip');
    heightNum = json.asInt('heightNum');
    indemnity = json.asBool('indemnity');
    logo = json.asString('logo');
    meetType = json.asInt('meetType');
    meetUserId = json.asInt('meetUserId');
    nickName = json.asString('nickName');
    videoCert = json.asBool('videoCert');
  }
}
