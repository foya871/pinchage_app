import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';

class CommunityPageController extends GetxController
    with GetTickerProviderStateMixin {
  // var tabs = <CommunityClassifyModel>[].obs;
  // var hotTitles = <ClassifyHotModel>[].obs;
  //
  // var communityList = <CommunityModel>[].obs;

  late TabController tabController;

  /// 搜索类型
  List<String> tabs = [
    "关注",
    "推荐",
  ];

  @override
  void onInit() {
    getCommunityClassify();
    super.onInit();
    // getHotTitleList();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  Future getCommunityClassify() async {
    final result = await Api.getCommunityClassify();

    if (result != null) {
      var list = result.where((e) => e.type == 1);
      tabs.addAll(list.map((e) => e.name ?? "").toList());
      tabController =
          TabController(length: tabs.length, vsync: this, initialIndex: 1);
      update();
    }
  }

  // Future getHotTitleList() async {
  //   final result = await Api.getHotTitleList();
  //
  //   if (result != null) {
  //     hotTitles.value = result;
  //   }
  // }
}
