import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../event_bus/event_bus.dart';
import '../../../services/storage_service.dart';

class SearchResultPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final searchApiUrl = 'search/keyWord';

  final storageService = Get.find<StorageService>();

  TextEditingController searchTextController = TextEditingController();

  /// 搜索类型
  List<Tab> tabs = const [
    Tab(text: "视频"),
    Tab(text: "茶友分享"),
    Tab(text: "个人发布"),
    Tab(text: "商家发布"),
    Tab(text: "经纪人"),
    Tab(text: "社区"),
  ];

  /// 搜索关键字
  final keyWord = "".obs;

  late TabController tabController;

  @override
  void onInit() {
    String initKeyWord = Get.arguments['keyWord'];
    searchTextController.text = initKeyWord;
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addListener(() => update());
    keyWord.value = initKeyWord;
    super.onInit();
  }

  void updateSearchKeyWord(String key) {
    keyWord.value = key;
    cacheSearchKeyWord();
    EventBusInst.fire(SearchEvent(key));
  }

  ///
  updateUI(String key) {
    searchTextController.text = key;
    updateSearchKeyWord(key);
  }

  void resetSearchKeyWord() {
    updateSearchKeyWord(searchTextController.text);
  }

  void cacheSearchKeyWord() {
    if (keyWord.value.isNotEmpty &&
        storageService.history.contains(keyWord.value)) {
      storageService.history.remove(keyWord.value);
    }
    storageService.setHistory(keyWord.value);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }
}
