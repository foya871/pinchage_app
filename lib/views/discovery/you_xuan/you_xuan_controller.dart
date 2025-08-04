import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/utils/logger.dart';

import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../model/community/meet_user_model.dart';
import '../../../model/meet/meet_user_list_model.dart';
import '../../../routes/routes.dart';
import '../../../services/storage_service.dart';

class YouXuanController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final TabController menuController;
  final PagingController<int, MeetUserModel> pagingController =
      PagingController<int, MeetUserModel>(firstPageKey: 1);
  StreamSubscription<DiscoveryEvent>? _discoveryEventSubscription;
  StreamSubscription<CityChangeEvent>? _cityChangeEventSubscription;
  String? cityName;
  String? provinceName;
  RxInt menuIndex = 0.obs;
  Map<String, dynamic>? filterMap;
  int sortType = 0;

  List<String> menuList = [
    '最新发布',
    '最多预约',
    '最多收藏',
    '随机排序',
    '价格最低',
    '价格最高',
    '评价最高'
  ];

  @override
  void onInit() {
    menuController = TabController(length: menuList.length, vsync: this);
    super.onInit();
    if (Get.find<StorageService>().cityName != null) {
      cityName = Get.find<StorageService>().cityName;
    }
    if (Get.find<StorageService>().provinceName != null) {
      provinceName = Get.find<StorageService>().provinceName;
    }
    _discoveryEventSubscription = EventBusInst.listen<DiscoveryEvent>((event) {
      filterMap = event.map;
      pagingController.refresh();
    });
    queryUserMeetList(1);
    _cityChangeEventSubscription =
        EventBusInst.listen<CityChangeEvent>((event) {
      if (event.cityName!.isNotEmpty) {
        cityName = event.cityName;
      }
      if (event.provinceName!.isNotEmpty) {
        provinceName = event.provinceName;
      }
      pagingController.refresh();
    });
  }

  @override
  void onReady() {
    super.onReady();
    pagingController.addPageRequestListener((pageKey) {
      queryUserMeetList(pageKey);
    });

    menuController.addListener(() {
      if (!menuController.indexIsChanging) {
        sortType = menuController.index;
        pagingController.refresh();
      }
    });
  }

  void onClick(String name) {
    logger.d(name);
    switch (name) {
      case '一元夺魁':
        Get.toNamed(Routes.championship);
        break;
      case '私人定制':
        Get.toNamed(Routes.privateCustom);
        break;
      case '视频认证':
        Get.toNamed(Routes.videoAuthentication);
        break;
      case '入驻商家':
        Get.toNamed(Routes.merchant);
        break;
      default:
        break;
    }
  }

  // 查询用户列表 91优选
  queryUserMeetList(int page) {
    Api.fetchMeetUserList(
            page: page,
            sortType: sortType,
            filterMap: filterMap,
            releaseUserType: 1,
            cityName: cityName,
            provinceName: provinceName)
        .then((value) {
      if (value.length < 20) {
        pagingController.appendLastPage(value);
      } else {
        pagingController.appendPage(value, page + 1);
      }
    });
  }

  @override
  void onClose() {
    menuController.dispose();
    pagingController.dispose();
    _discoveryEventSubscription?.cancel();
    _cityChangeEventSubscription?.cancel();
    super.onClose();
  }
}
