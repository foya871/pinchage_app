import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/model/discovery/luo_type_model.dart';

import '../../../../http/api/api.dart';
import 'tea_naked_chat_item_page_controller.dart';

class TeaNakedChatPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  RxInt tabIndex = 0.obs;
  List<String> tabItems = [];
  @override
  void onInit() {
    fetchLuoTypes();

    super.onInit();
  }

  @override
  void onClose() {
    tabController?.dispose();
    super.onClose();
  }

  fetchLuoTypes() async {
    List<LuoTypeModel>? res = await Api.fetchLuoTypes();
    if (res != null) {
      tabItems.add("热门推荐");

      tabItems.add("最新发布");
      for (var i = 0; i < res.length; i++) {
        tabItems.add(res[i].typeName ?? '');
      }
      for (var i = 0; i < tabItems.length; i++) {
        Get.lazyPut(
            () => TeaNakedChatItemPageController(
                classifyId: i.toString(), classifyTitle: tabItems[i]),
            tag: i.toString());
      }
      tabController = TabController(length: tabItems.length, vsync: this);
    }

    update();
  }
}
