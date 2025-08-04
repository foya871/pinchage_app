import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../event_bus/event_bus.dart';
import '../../../../event_bus/events/events.dart';
import '../../../../http/api/api.dart';
import '../../../../model/community/meet_user_model.dart';
import '../../../../model/meet/meet_type_model.dart';
import '../../../../services/storage_service.dart';

class TeasShareController extends GetxController
    with GetTickerProviderStateMixin {
  late final TabController tabControllerType;
  late final TabController tabControllerSubType;
  final PagingController<int, MeetUserModel> pagingController =
      PagingController<int, MeetUserModel>(firstPageKey: 1);
  final String tag;
  TeasShareController({required this.tag});
  int sortType = 0;
  int releaseUserType = 0;
  int? startScore; // 最低分
  int? endScore; // 最高分
  String? meetUserType;
  String? cityName;
  String? provinceName;
  StreamSubscription<CityChangeEvent>? _cityChangeEventSubscription;

  RxList<String> mainList = ['全部'].obs;
  List<String> subList = [];

  @override
  void onInit() {
    super.onInit();

    if (Get.find<StorageService>().cityName != null) {
      cityName = Get.find<StorageService>().cityName;
    }
    if (Get.find<StorageService>().provinceName != null) {
      provinceName = Get.find<StorageService>().provinceName;
    }
    pagingController.addPageRequestListener((pageKey) {
      queryPinChaUserMeetList(pageKey);
    });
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
    if (tag == 'share') {
      // 茶友分享
      subList = ['最新', '最多解锁', '最多收藏', '随机排序', '价格最低', '价格最高', '评价最高'];
      tabControllerSubType = TabController(length: subList.length, vsync: this);
      queryMeetTypes();
    } else {
      releaseUserType = 2;
      mainList = ['全部', '60-70分', '70-80分', '80-90分', '90+'].obs;
      subList = ['最新', '最多解锁', '最多收藏', '随机排序', '价格最低', '价格最高', '评价最高'];
      tabControllerType = TabController(length: mainList.length, vsync: this);
      tabControllerSubType = TabController(length: subList.length, vsync: this);
    }
  }

  Future<void> queryMeetTypes() async {
    List<MeetTypeModel> types = await Api.fetchMeetTypes(classify: 1) ?? [];
    for (var element in types) {
      mainList.add(element.typeName ?? '');
    }
    tabControllerType = TabController(length: mainList.length, vsync: this);
  }

  // 查询用户列表 91优选
  queryPinChaUserMeetList(int page) {
    Api.fetchMeetUserList(
            page: page,
            sortType: sortType,
            releaseUserType: releaseUserType,
            meetUserType: meetUserType,
            cityName: cityName,
            provinceName: provinceName,
            startScore: startScore,
            endScore: endScore)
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
    tabControllerType.dispose();
    tabControllerSubType.dispose();
    _cityChangeEventSubscription?.cancel();
  }

  void onTypeTap(String type) {
    if (tag == 'share') {
      meetUserType = type;
      if (type == '全部') {
        meetUserType = null;
      }
      pagingController.refresh();
    } else {
      // 认证女郎
      meetUserType = null;
      if (type == '全部') {
        startScore = null;
        endScore = null;
      } else {
        if (type == '60-70分') {
          startScore = 60;
          endScore = 70;
        } else if (type == '70-80分') {
          startScore = 70;
          endScore = 80;
        } else if (type == '80-90分') {
          startScore = 80;
          endScore = 90;
        } else if (type == '90+') {
          startScore = 90;
          endScore = null;
        }
      }
      pagingController.refresh();
    }
  }

  void onSubTypeTap(String type) {
    sortType = subList.indexOf(type);
    pagingController.refresh();
  }
}
