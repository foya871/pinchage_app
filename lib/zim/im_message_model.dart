import 'package:hive_ce/hive.dart';
import 'package:json2dart_safe/json2dart.dart';

import 'im_enum.dart';

class IMMessageModel extends HiveObject {
  /// 消息ID（用于客户端ACK回执）
  String? msgId;

  /// 消息内容类型：1-文本，2-图片，3-名片，4-预约下单，5-视频，6-如何下载App，7-你们软件安全吗，8-不满意可以换妹子吗，9-常见问题
  int? contentType;

  /// 发送者ID
  int? fromId;

  /// 发送者昵称
  String? fromNickName;

  /// 发送者头像
  String? fromHeadImage;

  /// 发送者平台：1-Android，2-iOS
  int? fromType;

  /// 接收者ID
  int? toId;

  /// 消息内容
  String? msgContent;
  /// 消息发送时间（时间戳）
  int? msgDate;


  /// 是否已读
  bool isRead;

  IMMessageModel({
    this.msgId,
    this.contentType = 1,
    this.fromId,
    this.fromNickName,
    this.fromHeadImage,
    this.fromType = 2,
    this.toId,
    this.msgContent,
    this.msgDate,
    this.isRead = false,
  });

  factory IMMessageModel.fromJson(Map<String, dynamic> json) {
    return IMMessageModel(
      msgId: json['msgId'],
      contentType: json['contentType'],
      fromId: json['fromId'],
      fromNickName: json['fromNickName'],
      fromHeadImage: json['fromHeadImage'],
      fromType: json['fromType'],
      toId: json['toId'],
      msgContent: json['msgContent'],
      msgDate: json['msgDate'],
      isRead: json['isRead'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'msgId': msgId,
      'contentType': contentType,
      'fromId': fromId,
      'fromNickName': fromNickName,
      'fromHeadImage': fromHeadImage,
      'fromType': fromType,
      'toId': toId,
      'msgContent': msgContent,
      'msgDate': msgDate,
      'isRead': isRead,
    };
  }

  @override
  String toString() {
    return 'IMMessageModel{msgId: $msgId, contentType: $contentType, fromId: $fromId, fromNickName: $fromNickName, fromHeadImage: $fromHeadImage, fromType: $fromType, toId: $toId, msgContent: $msgContent, msgDate: $msgDate, isRead: $isRead}';
  }
}

class IMContentModel  extends HiveObject{
  String? logo;
  String? nickName;
  String? price;
  int? userId;
  int? userType;
  String? bottomContent;
  int? unlockGold;
  String? monthPrice;
  bool? unlock;

  IMContentModel({
    this.logo,
    this.nickName,
    this.price,
    this.userId,
    this.userType,
    this.bottomContent,
    this.unlockGold,
    this.monthPrice,
    this.unlock,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('logo', logo)
      ..put('nickName', nickName)
      ..put('price', price)
      ..put('userId', userId)
      ..put('userType', userType)
      ..put('bottomContent', bottomContent)
      ..put('unlockGold', unlockGold)
      ..put('monthPrice', monthPrice)
      ..put('unlock', unlock);
  }

  IMContentModel.fromJson(Map<String, dynamic> json) {
    logo = json.asString('logo');
    nickName = json.asString('nickName');
    price = json.asString('price');
    userId = json.asInt('userId');
    userType = json.asInt('userType');
    bottomContent = json.asString('bottomContent');
    unlockGold = json.asInt('unlockGold');
    monthPrice = json.asString('monthPrice');
    unlock = json.asBool('unlock');
  }

  static IMContentModel toBean(Map<String, dynamic> json) =>
      IMContentModel.fromJson(json);
}
