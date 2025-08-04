import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrdersController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final orderTabController;
  final tabIndex = '进行中'.obs;
  @override
  void onInit() {
    super.onInit();
    orderTabController = TabController(length: 2, vsync: this);

    orderTabController.addListener(() {
      tabIndex.value = orderTabController.index == 0 ? '进行中' : '已完成';
    });
  }

  @override
  void onClose() {
    orderTabController.dispose();
    super.onClose();
  }
}
