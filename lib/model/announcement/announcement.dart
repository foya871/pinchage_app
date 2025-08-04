/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 11:58:05
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-08-28 11:58:10
 * @FilePath: /pinchage_app/lib/src/model/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class AnnouncementModel {
  int? annId;
  String? annJumpUrl;
  int? annPlatform;
  int? annType;
  String? appCenterUrl;
  String? buttonName;
  String? content;
  String? createdAt;
  String? creator;
  String? endTime;
  String? name;
  String? startTime;
  bool? status;
  String? updatedAt;

  AnnouncementModel({
    annId,
    annJumpUrl,
    annPlatform,
    annType,
    appCenterUrl,
    buttonName,
    content,
    createdAt,
    creator,
    endTime,
    name,
    startTime,
    status,
    updatedAt,
  });

  AnnouncementModel.add(String this.name);

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('annId', annId)
      ..put('annJumpUrl', annJumpUrl)
      ..put('annPlatform', annPlatform)
      ..put('annType', annType)
      ..put('appCenterUrl', appCenterUrl)
      ..put('buttonName', buttonName)
      ..put('content', content)
      ..put('createdAt', createdAt)
      ..put('creator', creator)
      ..put('endTime', endTime)
      ..put('name', name)
      ..put('startTime', startTime)
      ..put('status', status)
      ..put('updatedAt', updatedAt);
  }

  AnnouncementModel.fromJson(Map<String, dynamic> json) {
    annId = json.asInt('annId');
    annJumpUrl = json.asString('annJumpUrl');
    annPlatform = json.asInt('annPlatform');
    annType = json.asInt('annType');
    appCenterUrl = json.asString('appCenterUrl');
    // appCenterUrl = 'https://www.baidu.com';
    buttonName = json.asString('buttonName');
    // content = '1.会员才能够发布资源2.官方会根据地点、颜值等综合评估设置一定金币3.新用户多看防骗指南，可有效的避免上当受骗';
    content = json.asString("content");
    createdAt = json.asString('createdAt');
    creator = json.asString('creator');
    endTime = json.asString('endTime');
    name = json.asString('name');
    startTime = json.asString('startTime');
    status = json.asBool('status');
    updatedAt = json.asString('updatedAt');
  }

  ///测试显示的
  AnnouncementModel.test()
      : content = '1.会员才能够发布资源2.官方会根据地点、颜值等综合评估设置一定金币3.新用户多看防骗指南，可有效的避免上当受骗',
        appCenterUrl = 'https://www.baidu.com';

  static AnnouncementModel toBean(Map<String, dynamic> json) =>
      AnnouncementModel.fromJson(json);
}
