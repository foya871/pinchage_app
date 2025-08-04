/*
 * @Author: david wumingshi555888@gmail.com
 * @Date: 2025-05-10 12:54:56
 * @LastEditors: david wumingshi555888@gmail.com
 * @LastEditTime: 2025-05-11 11:24:06
 * @FilePath: /pinchage_app/lib/views/discovery/pin_cha/pin_cha_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/discovery/pin_cha/tea_report/tea_report_view.dart';
import 'package:pinchage_app/views/discovery/pin_cha/teas_share/teas_share_view.dart';

import '../../../routes/routes.dart';
import 'compensation/compensation_view.dart';

class PinChaController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  RxInt tabIndex = 0.obs;
  List<String> tabList = ['茶友分享', '认证女郎', '验茶报告'];
  List<Widget> tabViewList = [];
  RxBool isShow = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initTabViews();
    _queryCityAgentShow();
  }

  void _initTabViews() {
    tabViewList = [
      const TeasSharePage(tag: 'share').keepAlive, // 茶友分享
      const TeasSharePage(tag: 'certified').keepAlive, // 认证女郎
     TeaReportPage().keepAlive, // 验茶报告
    ];
  }

  _queryCityAgentShow() async {
    final result = await Api.getCityAgentShow();
    if (result == true) {
      tabList.insert(2, '赔付专区');
      tabViewList.insert(2, CompensationPage().keepAlive);
    }
    tabController = TabController(length: tabList.length, vsync: this);
    isShow.value = true;
  }

  void onClick(String name) {
    switch (name) {
      case '探花实录':
        Get.toNamed(Routes.flowersRecord);
        break;
      case '茶坊裸聊':
        Get.toNamed(Routes.teaNakedChat);
        break;
      case '签到福利':
        Get.toNamed(Routes.signin);
        break;
      case 'AI制作':
        Get.toNamed(Routes.aiHome);
        break;
      default:
        break;
    }
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
