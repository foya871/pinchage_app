/*
 * @Author: david wumingshi555888@gmail.com
 * @Date: 2025-05-10 12:54:56
 * @LastEditors: david wumingshi555888@gmail.com
 * @LastEditTime: 2025-05-11 11:08:18
 * @FilePath: /pinchage_app/lib/views/discovery/discovery_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/logger.dart';

import '../../event_bus/event_bus.dart';
import '../../event_bus/events/events.dart';
import '../../http/api/api.dart';
import '../../model/discovery/filter_critera_model.dart';
import '../../model/meet/meet_type_model.dart';
import '../../routes/routes.dart';
import '../../services/storage_service.dart';
import '../home/home_controller.dart';

class DiscoveryController extends GetxController
    with GetTickerProviderStateMixin {
  late final TabController tabController;
  late final TabController ageTabController;
  late final TabController cmTabController;
  late final TabController cupTabController;
  late final TabController sizeTabController;
  RxList chosesList = [].obs; // 选中的列表
  FilterCriteriaModel? filterCriteriaModel; // 筛选条件

  final List<Tab> ageTabs = [
    const Tab(text: '全部'),
    const Tab(text: '18-21岁'),
    const Tab(text: '21-24岁'),
    const Tab(text: '24-28岁'),
    const Tab(text: '28岁以上'),
  ];

  final List<Tab> cmTabs = [
    const Tab(text: '全部'),
  ];

  final List<Tab> cupTabs = [
    const Tab(text: '全部'),
    const Tab(text: 'A罩杯'),
    const Tab(text: 'B罩杯'),
    const Tab(text: 'C罩杯'),
    const Tab(text: 'D罩杯'),
    const Tab(text: 'E罩杯'),
    const Tab(text: 'F罩杯'),
  ];

  final List<Tab> sizeTabs = [
    const Tab(text: '全部'),
    const Tab(text: '小圈'),
    const Tab(text: '中圈'),
    const Tab(text: '大圈'),
  ];

  RxList<String> typeList = <String>[].obs;

  RxInt tabIndex = 0.obs;
  RxString city = ''.obs;
  String provinceName = '';

  @override
  void onInit() {
    city.value = Get.find<StorageService>().cityName ?? '';
    provinceName = Get.find<StorageService>().provinceName ?? '';
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      tabIndex.value = tabController.index;
    });
    ageTabController = TabController(length: ageTabs.length, vsync: this);

    cupTabController = TabController(length: cupTabs.length, vsync: this);
    sizeTabController = TabController(length: sizeTabs.length, vsync: this);
    super.onInit();
    queryFilter();
  }

  void onClick(String name) {
    logger.d(name);
    switch (name) {
      case 'sort':
        break;
      case 'search':
        Get.toNamed(Routes.search);
        // Get.toUserDetail(userId: 3048993);
        break;
      default:
        break;
    }
  }

  void onCityChange(String cityName, String provinceName) {
    city.value = cityName;
    provinceName = provinceName;
    EventBusInst.fire(CityChangeEvent(cityName, provinceName));
    Get.find<StorageService>().setCityName(cityName);
    Get.find<StorageService>().setProvinceName(provinceName);
  }

  // 获取筛选条件
  queryFilter() {
    Api.getFilterList().then((value) {
      if (value != null) {
        filterCriteriaModel = value;
        // 添加高度范围选项
        filterCriteriaModel?.heightRange?.forEach((e) {
          cmTabs.add(Tab(text: '${e.startHeight}-${e.endHeight}cm'));
        });
        cmTabController = TabController(length: cmTabs.length, vsync: this);

        filterCriteriaModel!.userTags?.forEach((e) {
          typeList.add(e.tagName ?? '');
        });
        // 通知 UI 更新
        update();
      }
    });
  }

  void onChoose(String name) {
    if (chosesList.contains(name)) {
      chosesList.remove(name);
    } else {
      chosesList.add(name);
    }
    update();
  }

  // 确认筛选
  void onConfirm() {
    // 获取选中的筛选条件
    String ageStr = ageTabs[ageTabController.index].text ?? '';
    Map<String, dynamic> map = {};
    if (ageTabController.index > 0) {
      if (ageStr == '18-21岁') {
        map['startAge'] = 18;
        map['endAge'] = 21;
      } else if (ageStr == '21-24岁') {
        map['startAge'] = 21;
        map['endAge'] = 24;
      } else if (ageStr == '24-28岁') {
        map['startAge'] = 24;
        map['endAge'] = 28;
      } else if (ageStr == '28岁以上') {
        map['startAge'] = 28;
      }
    }
    if (cmTabController.index > 0) {
      HeightRange rang =
          filterCriteriaModel!.heightRange![cmTabController.index - 1];
      map['startHeight'] = rang.startHeight;
      map['endHeight'] = rang.endHeight;
    }
    if (cupTabController.index > 0) {
      map['bust'] = cupTabs[cupTabController.index].text![0];
    }
    if (sizeTabController.index > 0) {
      map['circleType'] = sizeTabController.index;
    }
    if (chosesList.isNotEmpty) {
      map['serviceTags'] = chosesList;
    }
    EventBusInst.fire(DiscoveryEvent(map));
  }

  @override
  void onClose() {
    tabController.dispose();
    ageTabController.dispose();
    cmTabController.dispose();
    cupTabController.dispose();
    sizeTabController.dispose();
    super.onClose();
  }
}
