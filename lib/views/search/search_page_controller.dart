import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/http/service/api_service.dart';
import 'package:pinchage_app/model/classify/classify_hot_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/services/app_service.dart';
import 'package:pinchage_app/services/storage_service.dart';

import '../../event_bus/event_bus.dart';

class SearchPageController extends GetxController {
  final service = Get.find<StorageService>();

  TextEditingController searchTextController = TextEditingController();
  List<String> history = <String>[];
  final guessSearchWord = <String>[].obs;
  var keyWord = ''.obs;
  // var showTextField = false.obs;
  // RxList<ClassifyHotModel> tags = <ClassifyHotModel>[].obs;
  var classify = RxList<ClassifyHotModel>.empty(growable: true);
  // RxList<SearchHotSpotModel> hotSpots = <SearchHotSpotModel>[].obs;
  // int classifyId = 1;
  // FocusNode inputFocus = FocusNode();
  // StreamSubscription? keyboardVisibilityStream;
  StreamSubscription? subscription;

  @override
  void onInit() {
    history = service.history;
    getClassifyHotSearch();
    super.onInit();
    if (history.isEmpty == true) {
      service.initHistory();
    }
    // keyboardVisibilityStream =
    //     KeyboardVisibilityController().onChange.listen((isShow) {
    //       if (searchTextController.text.isNotEmpty) {
    //         showTextField.value = true;
    //       } else {
    //         showTextField.value = isShow;
    //       }
    //     });
    subscription = EventBusInst.listen<SearchEvent>((event) {
      addHistory(event.keyword);
      // history = service.history;
      update(['history']);
    });
  }

  startToSearch(String key) {
    if (key.isEmpty) {
      return;
    }
    keyWord.value = key;
    addHistory(key);
    history = service.history;
    update(['history']);
    Get.toNamed(
      Routes.searchResult,
      arguments: {
        'keyWord': key,
        // 'videoType': videoMark,
      },
    );
  }

  void addHistory(String v) {
    if (v.isNotEmpty && service.history.contains(v)) {
      service.history.remove(v);
      history.remove(v);
      update(['history']);
    }
    history.insert(0, v);
    service.setHistory(v);
  }

  void clearHistory() {
    history = [];
    service.deleteHistory();
    update(['history']);
  }

  Future<void> getClassifyHotSearch() async {
    final result = await httpInstance.get(url: '/hot/word/getHotWord');
    List<dynamic> list = result["data"] ?? [];
    classify.value = list.map((e) => ClassifyHotModel.fromJson(e)).toList();
    print("热搜词列表：${classify.value.length}");
  }

  @override
  void dispose() {
    // keyboardVisibilityStream?.cancel();
    searchTextController.dispose();
    Get.delete<SearchPageController>(tag: "search_page", force: true);
    super.dispose();
  }
}
