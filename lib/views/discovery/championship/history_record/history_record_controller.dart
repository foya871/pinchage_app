import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';

class HistoryRecordController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final tabController;

  List<Tab> tabs = const [
    Tab(text: "小圈注场"),
    Tab(text: "中圈注场"),
    Tab(text: "大圈注场"),
  ];
  RxInt currentIndex = 0.obs;
  @override
  void onInit() {
    super.onInit();

    final res = Get.arguments;
    currentIndex.value = res['type'];
    tabController = TabController(
        length: tabs.length, vsync: this, initialIndex: currentIndex.value);

    getHistoryRecord();
  }

  void getHistoryRecord() {
    Api.getWinnerHistoryList(numberType: 1, page: 1, pageSize: 20)
        .then((value) {});
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  void changeTab(int index) {
    currentIndex.value = index;
    update();
  }
}
