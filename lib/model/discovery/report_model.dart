import 'package:json2dart_safe/json2dart.dart';

class ReportModel {
  String? id;
  int? userId;
  String? nickName;
  String? logo;
  int? meetUserId;
  String? meetUserTitle;
  String? price;
  String? nightPrice;
  String? info;
  List<String>? feedbackImg;
  int? status;
  bool? quality;
  int? bgUserId;
  String? bgUserName;
  String? reviewDate;
  int? appearanceLevel;
  int? serveLevel;
  String? parentId;
  int? type;
  String? beUserId;
  String? beUserName;
  String? replyNum;
  String? createdAt;
  String? updatedAt;

  ReportModel({
    this.id,
    this.userId,
    this.nickName,
    this.logo,
    this.meetUserId,
    this.meetUserTitle,
    this.price,
    this.nightPrice,
    this.info,
    this.feedbackImg,
    this.status,
    this.quality,
    this.bgUserId,
    this.bgUserName,
    this.reviewDate,
    this.appearanceLevel,
    this.serveLevel,
    this.parentId,
    this.type,
    this.beUserId,
    this.beUserName,
    this.replyNum,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('id', this.id)
      ..put('userId', this.userId)
      ..put('nickName', this.nickName)
      ..put('logo', this.logo)
      ..put('meetUserId', this.meetUserId)
      ..put('meetUserTitle', this.meetUserTitle)
      ..put('price', this.price)
      ..put('nightPrice', this.nightPrice)
      ..put('info', this.info)
      ..put('feedbackImg', this.feedbackImg)
      ..put('status', this.status)
      ..put('quality', this.quality)
      ..put('bgUserId', this.bgUserId)
      ..put('bgUserName', this.bgUserName)
      ..put('reviewDate', this.reviewDate)
      ..put('appearanceLevel', this.appearanceLevel)
      ..put('serveLevel', this.serveLevel)
      ..put('parentId', this.parentId)
      ..put('type', this.type)
      ..put('beUserId', this.beUserId)
      ..put('beUserName', this.beUserName)
      ..put('replyNum', this.replyNum)
      ..put('createdAt', this.createdAt)
      ..put('updatedAt', this.updatedAt);
  }

  ReportModel.fromJson(Map<String, dynamic> json) {
    this.id = json.asString('id');
    this.userId = json.asInt('userId');
    this.nickName = json.asString('nickName');
    this.logo = json.asString('logo');
    this.meetUserId = json.asInt('meetUserId');
    this.meetUserTitle = json.asString('meetUserTitle');
    this.price = json.asString('price');
    this.nightPrice = json.asString('nightPrice');
    this.info = json.asString('info');
    this.feedbackImg = json.asList<String>('feedbackImg', null);
    this.status = json.asInt('status');
    this.quality = json.asBool('quality');
    this.bgUserId = json.asInt('bgUserId');
    this.bgUserName = json.asString('bgUserName');
    this.reviewDate = json.asString('reviewDate');
    this.appearanceLevel = json.asInt('appearanceLevel');
    this.serveLevel = json.asInt('serveLevel');
    this.parentId = json.asString('parentId');
    this.type = json.asInt('type');
    this.beUserId = json.asString('beUserId');
    this.beUserName = json.asString('beUserName');
    this.replyNum = json.asString('replyNum');
    this.createdAt = json.asString('createdAt');
    this.updatedAt = json.asString('updatedAt');
  }

  static ReportModel toBean(Map<String, dynamic> json) =>
      ReportModel.fromJson(json);
}
