/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 17:15:15
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-08-28 17:15:39
 * @FilePath: /pinchage_app/lib/src/model/advertisements/app_update.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';

class AppUpdateModel {
  bool? hasNewVersion;
  String? info;
  bool? isForceUpdate;
  String? link;
  int? packageType;
  String? size;
  String? versionNum;

  AppUpdateModel({
    this.hasNewVersion,
    this.info,
    this.isForceUpdate,
    this.link,
    this.packageType,
    this.size,
    this.versionNum,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('hasNewVersion', this.hasNewVersion)
      ..put('info', this.info)
      ..put('isForceUpdate', this.isForceUpdate)
      ..put('link', this.link)
      ..put('packageType', this.packageType)
      ..put('size', this.size)
      ..put('versionNum', this.versionNum);
  }

  AppUpdateModel.fromJson(Map<String, dynamic> json) {
    this.hasNewVersion = json.asBool("hasNewVersion");
    // this.hasNewVersion = true;
    this.info = json.asString("info");
    // this.info = '1.会员才能够发布资源2.官方会根据地点、颜值等综合评估设置一定金币3.新用户多看防骗指南，可有效的避免上当受骗';
    // this.isForceUpdate = json.asBool('isForceUpdate');
    this.isForceUpdate = false;
    this.link = json.asString('link');
    // this.link = 'https://www.baidu.com';
    this.packageType = json.asInt('packageType');
    this.size = json.asString('size');
    this.versionNum = json.asString("versionNum");
  }

  AppUpdateModel.test()
      : info = '1.会员才能够发布资源2.官方会根据地点、颜值等综合评估设置一定金币3.新用户多看防骗指南，可有效的避免上当受骗',
        isForceUpdate = true,
        link = 'https://www.baidu.com',
        versionNum = '1.0.0',
        hasNewVersion = true;

  static AppUpdateModel toBean(Map<String, dynamic> json) =>
      AppUpdateModel.fromJson(json);
}
