import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/advertisements/ad_resp_model.dart';
import 'package:pinchage_app/model/community/community_model.dart';

import '../../../model/classify/classify_models.dart';
import '../../../utils/enum.dart';
import '../../../utils/initAdvertisementInfo.dart';

class RecordOfFlowersPageController extends GetxController
    with GetTickerProviderStateMixin {
  var ads = <AdvertisementInfos>[].obs;
  var classifyTabs = <ClassifyModel>[].obs;
  var key = GlobalKey();
  var sortList = ['最新', '最热'];
  var sortStr = '';

  var communityList = <CommunityModel>[].obs;

  late TabController tabController;

  @override
  void onInit() {
    getHotTopic();
    super.onInit();
    ads.value = initSequenceAdvertisementInfo(AdPlaceNameEnum.BT_BANNER);
    tabController = TabController(
        length: classifyTabs.length, vsync: this, initialIndex: 0);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }

  Future getHotTopic() async {
    final result = await Api.fetchShiPinClasifyList();

    if (result != null) {
      classifyTabs.value.add(
          ClassifyModel.fromJson({'classifyTitle': '全部视频', 'classifyId': 0}));
      classifyTabs.value.addAll(result);
      tabController = TabController(
          length: classifyTabs.length, vsync: this, initialIndex: 0);
      update();
    }
  }
}
