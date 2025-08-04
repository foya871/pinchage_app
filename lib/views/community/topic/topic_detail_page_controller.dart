import 'package:flutter/material.dart';
import 'package:get/get.dart';

// import '../../../http/api/api.dart';
import '../../../http/api/api.dart';
import '../../../model/community/community_topic_model.dart';

class TopicDetailPageController extends GetxController
    with GetTickerProviderStateMixin {
  // var topic = CommunityTopicModel.empty().obs;
  var topicName = ''.obs;
  late TabController tabController;
  final RxInt tabIndex = 0.obs;

  /// 搜索类型
  List<Tab> tabs = const [
    Tab(text: "最新"),
    Tab(text: "推荐"),
    Tab(text: "最热"),
    Tab(text: "精华"),
    Tab(text: "视频"),
  ];

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    if (Get.parameters.isNotEmpty) {
      topicName.value = Get.parameters['topic'] ?? '';
      print("topicName = ${topicName.value}");
      // getTopicDetail(topicName.value);
    }
    super.onInit();

    tabController.addListener(() {
      tabIndex.value = tabController.index;
    });
  }

  @override
  void onClose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.onClose();
  }

  // Future getTopicDetail(String topicName) async {
  //   final result = await Api.getTopicInfo(topic: topicName);
  //
  //   if (result != null) {
  //     topic.value = result;
  //   }
  // }
}
