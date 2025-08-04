import 'package:json2dart_safe/json2dart.dart';

class MeetFeedbackModel {
  int? appearanceLevel;
  int? beUserId;
  String? beUserName;
  int? bgUserId;
  String? bgUserName;
  DateTime? createdAt;
  List<String>? feedbackImg;
  String? id;
  String? info;
  String? logo;
  int? meetUserId;
  String? meetUserTitle;
  String? nickName;
  int? nightPrice;
  String? parentId;
  int? price;
  bool? quality;
  int? replyNum;
  DateTime? reviewDate;
  int? serveLevel;
  int? status;
  int? type;
  DateTime? updatedAt;
  int? userId;

  MeetFeedbackModel({
    this.appearanceLevel,
    this.beUserId,
    this.beUserName,
    this.bgUserId,
    this.bgUserName,
    this.createdAt,
    this.feedbackImg,
    this.id,
    this.info,
    this.logo,
    this.meetUserId,
    this.meetUserTitle,
    this.nickName,
    this.nightPrice,
    this.parentId,
    this.price,
    this.quality,
    this.replyNum,
    this.reviewDate,
    this.serveLevel,
    this.status,
    this.type,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('appearanceLevel', this.appearanceLevel)
      ..put('beUserId', this.beUserId)
      ..put('beUserName', this.beUserName)
      ..put('bgUserId', this.bgUserId)
      ..put('bgUserName', this.bgUserName)
      ..put('createdAt', this.createdAt?.toIso8601String())
      ..put('feedbackImg', this.feedbackImg)
      ..put('id', this.id)
      ..put('info', this.info)
      ..put('logo', this.logo)
      ..put('meetUserId', this.meetUserId)
      ..put('meetUserTitle', this.meetUserTitle)
      ..put('nickName', this.nickName)
      ..put('nightPrice', this.nightPrice)
      ..put('parentId', this.parentId)
      ..put('price', this.price)
      ..put('quality', this.quality)
      ..put('replyNum', this.replyNum)
      ..put('reviewDate', this.reviewDate?.toIso8601String())
      ..put('serveLevel', this.serveLevel)
      ..put('status', this.status)
      ..put('type', this.type)
      ..put('updatedAt', this.updatedAt?.toIso8601String())
      ..put('userId', this.userId);
  }

  MeetFeedbackModel.fromJson(Map<String, dynamic> json) {
    this.appearanceLevel = json.asInt('appearanceLevel');
    this.beUserId = json.asInt('beUserId');
    this.beUserName = json.asString('beUserName');
    this.bgUserId = json.asInt('bgUserId');
    this.bgUserName = json.asString('bgUserName');
    this.createdAt = json['createdAt'] != null
        ? DateTime.parse(json['createdAt'] as String)
        : null;
    this.feedbackImg = json.asList<String>('feedbackImg');
    this.id = json.asString('id');
    this.info = json.asString('info');
    this.logo = json.asString('logo');
    this.meetUserId = json.asInt('meetUserId');
    this.meetUserTitle = json.asString('meetUserTitle');
    this.nickName = json.asString('nickName');
    this.nightPrice = json.asInt('nightPrice');
    this.parentId = json.asString('parentId');
    this.price = json.asInt('price');
    this.quality = json.asBool('quality');
    this.replyNum = json.asInt('replyNum');
    this.reviewDate = json['reviewDate'] != null
        ? DateTime.parse(json['reviewDate'] as String)
        : null;
    this.serveLevel = json.asInt('serveLevel');
    this.status = json.asInt('status');
    this.type = json.asInt('type');
    this.updatedAt = json['updatedAt'] != null
        ? DateTime.parse(json['updatedAt'] as String)
        : null;
    this.userId = json.asInt('userId');
  }

  static MeetFeedbackModel toBean(Map<String, dynamic> json) =>
      MeetFeedbackModel.fromJson(json);
}
