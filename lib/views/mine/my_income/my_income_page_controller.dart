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

class MyIncomePageController extends GetxController
    with GetTickerProviderStateMixin {
  var followList = <FansFollowerModel>[].obs;

  late TabController tabController;

  var page = 1;

  late TabController parentTabCtr;

  var todayIncome = 0.0;
  var totalIncome = 0.0;
  final selectDateTime = ''.obs;
  final dateTime = DateTime(DateTime.now().year, DateTime.now().month).obs;

  /// 搜索类型
  List<Tab> tabs = const [
    Tab(text: "花苑收益"),
    Tab(text: "帖子收益"),
  ];

  @override
  void onInit() {
    getIncomeStat();
    super.onInit();
    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: 0);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  void getIncomeStat() async {
    try {
      final response = await httpInstance.get(
        url: 'user/incomeStat',
        queryMap: {},
        // complete: FansFollowerModel.fromJson,
      );
      if (response != null) {
        Map<String, dynamic> data = response['data'];
        todayIncome = data['todayIncome'];
        totalIncome = data['totalIncome'];
        update();
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
