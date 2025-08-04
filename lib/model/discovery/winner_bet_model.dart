import 'package:json2dart_safe/json2dart.dart';

class WinnerBetModel {
  int? numberId;
  int? number;
  int? numberType;
  int? openPeriods;
  int? nowOpenPeriods;
  int? nowJoin;
  List<NowJoinList>? nowJoinList;
  int? winnerId;
  String? winnerName;
  String? winnerLogo;
  int? totalInBet;
  int? lastNumberId;

  WinnerBetModel({
    this.numberId,
    this.number,
    this.numberType,
    this.openPeriods,
    this.nowOpenPeriods,
    this.nowJoin,
    this.nowJoinList,
    this.winnerId,
    this.winnerName,
    this.winnerLogo,
    this.totalInBet,
    this.lastNumberId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('numberId', this.numberId)
      ..put('number', this.number)
      ..put('numberType', this.numberType)
      ..put('openPeriods', this.openPeriods)
      ..put('nowOpenPeriods', this.nowOpenPeriods)
      ..put('nowJoin', this.nowJoin)
      ..put('nowJoinList', this.nowJoinList?.map((v) => v.toJson()).toList())
      ..put('winnerId', this.winnerId)
      ..put('winnerName', this.winnerName)
      ..put('winnerLogo', this.winnerLogo)
      ..put('totalInBet', this.totalInBet)
      ..put('lastNumberId', this.lastNumberId);
  }

  WinnerBetModel.fromJson(Map<String, dynamic> json) {
    this.numberId = json.asInt('numberId');
    this.number = json.asInt('number');
    this.numberType = json.asInt('numberType');
    this.openPeriods = json.asInt('openPeriods');
    this.nowOpenPeriods = json.asInt('nowOpenPeriods');
    this.nowJoin = json.asInt('nowJoin');
    this.nowJoinList =
        json.asList<NowJoinList>('nowJoinList', (v) => NowJoinList.fromJson(v));
    this.winnerId = json.asInt('winnerId');
    this.winnerName = json.asString('winnerName');
    this.winnerLogo = json.asString('winnerLogo');
    this.totalInBet = json.asInt('totalInBet');
    this.lastNumberId = json.asInt('lastNumberId');
  }

  static WinnerBetModel toBean(Map<String, dynamic> json) =>
      WinnerBetModel.fromJson(json);
}

class NowJoinList {
  int? userId;
  String? nickName;
  String? logo;

  NowJoinList({
    this.userId,
    this.nickName,
    this.logo,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('userId', this.userId)
      ..put('nickName', this.nickName)
      ..put('logo', this.logo);
  }

  NowJoinList.fromJson(Map<dynamic, dynamic> json) {
    this.userId = json.asInt('userId');
    this.nickName = json.asString('nickName');
    this.logo = json.asString('logo');
  }
}

// 投注记录model
class UserBetModel {
  String? nickName;
  int? betPrice;
  String? recordAt;
  String? createdAt;
  String? updatedAt;

  UserBetModel({
    this.nickName,
    this.betPrice,
    this.recordAt,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('nickName', this.nickName)
      ..put('betPrice', this.betPrice)
      ..put('recordAt', this.recordAt)
      ..put('createdAt', this.createdAt)
      ..put('updatedAt', this.updatedAt);
  }

  UserBetModel.fromJson(Map<String, dynamic> json) {
    this.nickName = json.asString('nickName');
    this.betPrice = json.asInt('betPrice');
    this.recordAt = json.asString('recordAt');
    this.createdAt = json.asString('createdAt');
    this.updatedAt = json.asString('updatedAt');
  }

  static UserBetModel toBean(Map<String, dynamic> json) =>
      UserBetModel.fromJson(json);
}

// 往期记录model
class HistoryBetModel {
  int? number;
  int? numberType;
  String? winnerName;
  String? winnerLogo;
  String? openDateAt;
  int? totalInBet;

  HistoryBetModel({
    this.number,
    this.numberType,
    this.winnerName,
    this.winnerLogo,
    this.openDateAt,
    this.totalInBet,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('number', this.number)
      ..put('numberType', this.numberType)
      ..put('winnerName', this.winnerName)
      ..put('winnerLogo', this.winnerLogo)
      ..put('openDateAt', this.openDateAt)
      ..put('totalInBet', this.totalInBet);
  }

  HistoryBetModel.fromJson(Map<String, dynamic> json) {
    this.number = json.asInt('number');
    this.numberType = json.asInt('numberType');
    this.winnerName = json.asString('winnerName');
    this.winnerLogo = json.asString('winnerLogo');
    this.openDateAt = json.asString('openDateAt');
    this.totalInBet = json.asInt('totalInBet');
  }

  static HistoryBetModel toBean(Map<String, dynamic> json) =>
      HistoryBetModel.fromJson(json);
}

// 上期中奖者
class LastWinnerModel {
  String? nickName;
  int? numberType;

  LastWinnerModel({
    this.nickName,
    this.numberType,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('nickName', this.nickName)
      ..put('numberType', this.numberType);
  }

  LastWinnerModel.fromJson(Map<String, dynamic> json) {
    this.nickName = json.asString('nickName');
    this.numberType = json.asInt('numberType');
  }

  static LastWinnerModel toBean(Map<String, dynamic> json) =>
      LastWinnerModel.fromJson(json);
}
