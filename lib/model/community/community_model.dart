import 'package:json2dart_safe/json2dart.dart';
import 'package:pinchage_app/model/community/community_info_model.dart';
import 'package:pinchage_app/model/community/topic_model.dart';

import 'community_video_model.dart';

class CommunityModel {
  int? dynamicId;
  int? dynamicType;
  int? userId;
  String? title;
  String? contentText;
  List<String>? images;
  CommunityVideoModel? video;
  String? coverImg;
  int? fakeLikes;
  int? fakeWatchTimes;
  int? commentNum;
  String? nickName;
  String? logo;
  int? gender;
  int? vipStatus;
  bool? topDynamic;
  bool? featured;
  int? status;
  int? dynamicMark;
  String? notPass;
  bool? isLike;
  bool? isAttention;
  String? jumpType;
  String? jumpUrl;
  String? checkAt;
  String? showType;
  bool? canWatch;
  double? price;
  int? reasonType;
  String? classifyName;
  TopicModel? topic;
  int? broker;

  CommunityModel({
    dynamicId,
    dynamicType,
    userId,
    title,
    contentText,
    images,
    video,
    coverImg,
    fakeLikes,
    fakeWatchTimes,
    commentNum,
    nickName,
    logo,
    gender,
    vipStatus,
    topDynamic,
    featured,
    status,
    dynamicMark,
    notPass,
    isLike,
    isAttention,
    jumpType,
    jumpUrl,
    checkAt,
    showType,
    canWatch,
    price,
    reasonType,
    classifyName,
    topic,
    broker,
  });

  String get dynamicTypeText {
    if (dynamicMark == 1) {
      return "#会员贴";
    } else if (dynamicMark == 2) {
      return "#金币贴";
    } else {
      return "";
    }
  }

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('dynamicId', dynamicId)
      ..put('dynamicType', dynamicType)
      ..put('userId', userId)
      ..put('title', title)
      ..put('contentText', contentText)
      ..put('images', images)
      ..put('video', video?.toJson())
      ..put('coverImg', coverImg)
      ..put('fakeLikes', fakeLikes)
      ..put('fakeWatchTimes', fakeWatchTimes)
      ..put('commentNum', commentNum)
      ..put('nickName', nickName)
      ..put('logo', logo)
      ..put('gender', gender)
      ..put('vipStatus', vipStatus)
      ..put('topDynamic', topDynamic)
      ..put('featured', featured)
      ..put('status', status)
      ..put('dynamicMark', dynamicMark)
      ..put('notPass', notPass)
      ..put('isLike', isLike)
      ..put('isAttention', isAttention)
      ..put('jumpType', jumpType)
      ..put('jumpUrl', jumpUrl)
      ..put('checkAt', checkAt)
      ..put('showType', showType)
      ..put('canWatch', canWatch)
      ..put('price', price)
      ..put('reasonType', reasonType)
      ..put('classifyName', classifyName)
      ..put('topic', topic?.toJson())
      ..put('broker', broker);
  }

  CommunityModel.fromJson(Map<String, dynamic> json) {
    dynamicId = json.asInt('dynamicId');
    dynamicType = json.asInt('dynamicType');
    userId = json.asInt('userId');
    title = json.asString('title');
    contentText = json.asString('contentText');
    images = json.asList<String>('images', null);
    video = json.asBean('video',
        (v) => CommunityVideoModel.fromJson(Map<String, dynamic>.from(v)));
    coverImg = json.asString('coverImg');
    fakeLikes = json.asInt('fakeLikes');
    fakeWatchTimes = json.asInt('fakeWatchTimes');
    commentNum = json.asInt('commentNum');
    nickName = json.asString('nickName');
    logo = json.asString('logo');
    gender = json.asInt('gender');
    vipStatus = json.asInt('vipStatus');
    topDynamic = json.asBool('topDynamic');
    featured = json.asBool('featured');
    status = json.asInt('status');
    dynamicMark = json.asInt('dynamicMark');
    notPass = json.asString('notPass');
    isLike = json.asBool('isLike');
    isAttention = json.asBool('isAttention');
    jumpType = json.asString('jumpType');
    jumpUrl = json.asString('jumpUrl');
    checkAt = json.asString('checkAt');
    showType = json.asString('showType');
    canWatch = json.asBool('canWatch');
    price = json.asDouble('price');
    reasonType = json.asInt('reasonType');
    classifyName = json.asString('classifyName');
    topic = json.asBean(
        'topic', (v) => TopicModel.fromJson(Map<String, dynamic>.from(v)));
    broker = json.asInt('broker');
  }

  static CommunityModel toBean(dynamic json) => CommunityModel.fromJson(json);
}
