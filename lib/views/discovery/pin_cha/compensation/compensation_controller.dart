import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../../../event_bus/event_bus.dart';
import '../../../../event_bus/events/events.dart';
import '../../../../http/api/api.dart';
import '../../../../model/meet/meet_type_model.dart';
import '../../../../services/storage_service.dart';
import '../../../../utils/logger.dart';
import '../../../../model/community/meet_user_model.dart';
import '../../../home/home_controller.dart';
import '../teas_share/teas_share_controller.dart';

class CompensationController extends GetxController
    with GetTickerProviderStateMixin {
  late final TabController tabControllerType;
  late final TabController tabControllerSubType;
  final PagingController<int, MeetUserModel> pagingController =
      PagingController<int, MeetUserModel>(firstPageKey: 1);
  StreamSubscription<CityChangeEvent>? _cityChangeEventSubscription;
  String? meetUserType;
  String? cityName;
  String? provinceName;
  int sortType = 0;
  RxList<String> mainList = ['全部'].obs;
  List<String> subList = ['最新', '最多解锁', '最多收藏', '随机排序', '价格最低', '价格最高', '评价最高'];

  @override
  void onInit() {
    super.onInit();

    queryMeetTypes();
    if (Get.find<StorageService>().cityName != null) {
      cityName = Get.find<StorageService>().cityName;
    }
    if (Get.find<StorageService>().provinceName != null) {
      provinceName = Get.find<StorageService>().provinceName;
    }

    tabControllerSubType = TabController(length: subList.length, vsync: this);
    pagingController.addPageRequestListener((pageKey) {
      return queryPinChaUserMeetList(pageKey);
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
  }

  Future<void> queryMeetTypes() async {
    List<MeetTypeModel> types = await Api.fetchMeetTypes(classify: 3) ?? [];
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
      releaseUserType: 3,
      meetUserType: meetUserType,
      cityName: cityName,
      provinceName: provinceName,
    ).then((value) {
      if (value.length < 20) {
        pagingController.appendLastPage(value);
      } else {
        pagingController.appendPage(value, page + 1);
      }
    });
  }

  void onTypeTap(String type) {
    meetUserType = type;
    if (type == '全部') {
      meetUserType = null;
    }
    pagingController.refresh();
  }

  void onSubTypeTap(String type) {
    sortType = subList.indexOf(type);
    pagingController.refresh();
  }

  @override
  void onClose() {
    tabControllerType.dispose();
    tabControllerSubType.dispose();
    pagingController.dispose();
    _cityChangeEventSubscription?.cancel();
    super.onClose();
  }
}
