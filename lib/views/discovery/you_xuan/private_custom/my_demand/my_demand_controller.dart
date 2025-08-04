import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyDemandController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final demandTabController;
  final tabIndex = '进行中'.obs;
  @override
  void onInit() {
    super.onInit();
    demandTabController = TabController(length: 2, vsync: this);

    demandTabController.addListener(() {
      // if (!demandTabController.indexIsChanging) {
      tabIndex.value = demandTabController.index == 0 ? '进行中' : '已完成';
      // }
    });
  }

  @override
  void onClose() {
    demandTabController.dispose();
    super.onClose();
  }
}
