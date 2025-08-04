import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/http/service/api_service.dart';
import 'package:pinchage_app/model/classify/classify_hot_model.dart';
import 'package:pinchage_app/model/comment/comment_send_model.dart';
import 'package:pinchage_app/model/community/community_classify_model.dart';
import 'package:pinchage_app/model/community/community_model.dart';

import '../../../model/mine/fans_follower_model.dart';
import '../community_page_controller.dart';

class CommunityFollowPageController extends GetxController
    with GetTickerProviderStateMixin {
  var followList = <FansFollowerModel>[].obs;

  late TabController tabController;

  var page = 1;

  late TabController parentTabCtr;
  CommunityPageController parentCtr = Get.find<CommunityPageController>();

  var screenWidth = 0.0.obs;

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
    getFollowList();
    super.onInit();
    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: 0);
    parentTabCtr = parentCtr.tabController;
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  void getFollowList() async {
    try {
      final response = await httpInstance.get(
        url: 'user/attentionList',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: FansFollowerModel.fromJson,
      );
      if (response != null) {
        followList.addAll(response);
        update();
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future communityAttention(int toUserId, bool isAttention, int index) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (resp) {
      followList[index].attention = !isAttention;
      update();
    }
  }
}
