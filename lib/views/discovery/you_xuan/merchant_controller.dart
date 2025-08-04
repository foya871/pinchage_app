import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../model/discovery/broker_model.dart';

class MerchantController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final TabController tabController;
  final PagingController<int, BrokerModel> pagingController =
      PagingController<int, BrokerModel>(firstPageKey: 1);
  RxInt menuIndex = 0.obs;

  List<String> menuList = ['成交最多', '妹子最多', '最新入驻'];

  RxList<BrokerModel> topBrokerList = <BrokerModel>[].obs;
  int _pageSize = 10;
  @override
  void onInit() {
    tabController = TabController(length: menuList.length, vsync: this);
    getTopBrokerList();
    pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  void changeMenuIndex(int index) {
    menuIndex.value = index;
  }

  getTopBrokerList() async {
    var res = await Api.getFeaturedBrokerList();
    topBrokerList.value = res;
  }

  void _initListData(int pageKey) {
    Api.getAllBrokerList(
            page: pageKey, pageSize: _pageSize, sortType: menuIndex.value)
        .then((value) {
      if (value.length < _pageSize) {
        pagingController.appendLastPage(value);
      } else {
        pagingController.appendPage(value, pageKey + 1);
      }
    });
  }
}
