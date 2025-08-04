import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/community/community_model.dart';

import '../../../model/community/community_topic_model.dart';
import '../community_page_controller.dart';

class CommunityRecommendPageController extends GetxController
    with GetTickerProviderStateMixin {
  // var tabs = <CommunityClassifyModel>[].obs;
  var topics = <CommunityTopicModel>[].obs;

  var communityList = <CommunityModel>[].obs;

  late TabController tabController;

  late TabController parentTabCtr;
  CommunityPageController parentCtr = Get.find<CommunityPageController>();

  /// 搜索类型
  List<Tab> tabs = const [
    Tab(text: "最新"),
    Tab(text: "推荐"),
    Tab(text: "最热"),
    Tab(text: "精华"),
    Tab(text: "视频"),
  ];

  CommunityRecommendPageController(this.classifyName);

  var classifyName = '';

  @override
  void onInit() {
    super.onInit();
    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: 0);
    parentTabCtr = parentCtr.tabController;
    getHotTopic();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  Future getHotTopic() async {
    if (classifyName!='推荐') {
      final result = await Api.getHotTopic(classify: classifyName);

      if (result != null) {
        topics.value = result;
      }
    }
  }
}
