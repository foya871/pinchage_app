import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../../../../components/diolog/dialog.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../model/discovery/private_custom_model.dart';
import '../../../../routes/routes.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/logger.dart';
import '../../discovery_controller.dart';

class PrivateCustomController extends GetxController
    with GetTickerProviderStateMixin {
  late final TabController tabController_address;
  late final TabController tabController_type;
  late final TabController tabController_time;
  final pagingController =
      PagingController<int, PrivateCustomModel>(firstPageKey: 1);

  int? privateType;
  int status = 0;
  String? city;
  RxList<String> addressList = ['全部'].obs;
  final typeList = ['全部', '楼凤', '外围', '兼职', '包养', '会所', '男同'];
  final timeList = ['待接单', '进行中', '已完成', '取消'];

  @override
  void onInit() {
    super.onInit();

    Get.find<DiscoveryController>()
        .filterCriteriaModel
        ?.hotCity
        ?.forEach((element) {
      addressList.add(element.name!);
    });

    tabController_address =
        TabController(length: addressList.length, vsync: this);
    tabController_type = TabController(length: typeList.length, vsync: this);
    tabController_time = TabController(length: timeList.length, vsync: this);
  }

  @override
  void onReady() {
    super.onReady();
    pagingController.addPageRequestListener((pageKey) {
      queryPrivateList(pageKey);
    });

    tabController_type.addListener(() {
      if (tabController_type.indexIsChanging) return;
      privateType = tabController_type.index;
      if (privateType == 0) {
        privateType = null;
      }
      pagingController.refresh();
    });

    tabController_time.addListener(() {
      if (tabController_time.indexIsChanging) return;
      status = tabController_time.index;
      pagingController.refresh();
    });

    queryPrivateList(1);
  }

  queryPrivateList(int page) {
    Api.getPrivateCustomList(
      page: page,
      pageSize: 20,
      privateType: privateType,
      status: status,
      city: city,
    ).then((value) {
      if (value.length < 20) {
        pagingController.appendLastPage(value);
      } else {
        pagingController.appendPage(value, page + 1);
      }
    });
  }

  void onAddressTap(String address) {
    logger.d('address: $address');
    if (address == '全部') {
      city = null;
    } else {
      city = address;
    }
    pagingController.refresh();
  }

  void onReleaseTap() {
    int vipStatus = Get.find<UserService>().user.vipStatus ?? 0;
    if (vipStatus < 2) {
      showAlertDialog(
        Get.context!,
        title: "提示",
        message: '可以使用该功能快捷发布预约意向单，入驻平台的经纪人皆可抢单，按你的要求推荐适合妹子们，该功能只对年卡会员以上开放',
        leftText: '取消',
        rightText: "充值会员",
        backgroundImage: AppImagePath.app_default_dialog_bg,
        onRightButton: () => Get.toVip(),
      );
      return;
    }
    Get.toNamed(Routes.privateCustomRelease);
  }

  void onMyDemandTap() {
    Get.toNamed(Routes.privateCustomMyDemand);
  }

  void onMyOrderTap() {
    if (Get.find<UserService>().user.broker! != 1) {
      showAlertDialog(
        Get.context!,
        title: "提示",
        message: '您未入驻认证，不支持该接单功能',
        leftText: '取消',
        rightText: "经纪人认证",
        backgroundImage: AppImagePath.app_default_dialog_bg,
        onRightButton: () => Get.toNamed(Routes.brokerCertification),
      );
      return;
    }
    Get.toNamed(Routes.privateCustomMyOrders);
  }

  @override
  void onClose() {
    tabController_address.dispose();
    tabController_type.dispose();
    tabController_time.dispose();
    pagingController.dispose();
  }
}
