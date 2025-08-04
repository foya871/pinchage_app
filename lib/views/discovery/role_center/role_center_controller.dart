import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:tuple/tuple.dart';

import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../model/user/user_info_model.dart';
import 'community_person_page.dart';
import 'merchant_release_page.dart';
import 'person_release_page.dart';

class RoleCenterController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  late int userId;
  int releaseUserType = -1;
  RxBool isInit = false.obs;
  RxBool isAttention = false.obs;
  final user = UserInfo.fromJson({}).obs;

  RxList<String> tabs = <String>[].obs;
  List<Widget> children = [];
  List<Tuple2<String, int>> countList = [];
  RxString cardType = ''.obs;
  RxString cityName = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final arguments = Get.arguments;
    if (arguments == null || arguments['userId'] == null) {
      logger.d('参数错误');
      tabController = TabController(length: 0, vsync: this);
      return;
    }
    userId = arguments['userId'];
    getUserInfo();
  }

  Future<void> getUserInfo() async {
    Api.getUserInfo(userId: userId).then((value) {
      if (value != null) {
        dealWithUserInfo(value);
      }
    });
  }

  void dealWithUserInfo(UserInfo userInfo) {
    user.value = userInfo;
    cityName.value = userInfo.cityName ?? '';
    if (userInfo.broker == 1) {
      //经纪人
      tabs.value = ['商家发布', '热门', '社区'];
      children.add(MerchantReleasePage(userId: userId, releaseUserType: 1, city: cityName.value).keepAlive);
      children.add(
          MerchantReleasePage(userId: userId, releaseUserType: 1, isHot: true, city: cityName.value).keepAlive);
      countList.add(Tuple2('接单数', userInfo.fakeOrderNum ?? 0));
      countList.add(Tuple2('妹子数', userInfo.releaseNum ?? 0));
      countList.add(Tuple2('担保金', userInfo.indemnityPrice ?? 0));
    } else if (userInfo.broker == 2) {
      tabs.value = ['个人发布', '社区'];
      children.add(PersonReleasePage(userId: userId, releaseUserType: 2));
      countList.add(Tuple2('接单数', userInfo.fakeOrderNum ?? 0));
      countList.add(Tuple2('妹子数', userInfo.releaseNum ?? 0));
    } else if (userInfo.broker == 3) {
      tabs.value = ['城市代理', '热门', '社区'];
      children.add(MerchantReleasePage(userId: userId, releaseUserType: 3, city: cityName.value).keepAlive);
      children.add(
          MerchantReleasePage(userId: userId, releaseUserType: 3, isHot: true, city: cityName.value).keepAlive);
      countList.add(Tuple2('接单数', userInfo.fakeOrderNum ?? 0));
      countList.add(Tuple2('妹子数', userInfo.releaseNum ?? 0));
      countList.add(Tuple2('担保金', userInfo.indemnityPrice ?? 0));
    } else {
      tabs.value = ['茶友分享', '社区'];
      children.add(PersonReleasePage(userId: userId, releaseUserType: 0));
      countList.add(Tuple2('接单数', userInfo.fakeOrderNum ?? 0));
      countList.add(Tuple2('妹子数', userInfo.releaseNum ?? 0));
    }
    
    cardType.value = getCardType(userInfo.vipStatus ?? 0);
    isAttention.value = userInfo.attention ?? false;
    children.add(CommunityPersonPage(userId: userId));
    tabController = TabController(length: tabs.length, vsync: this);
    releaseUserType = userInfo.broker ?? -1;
    isInit.value = true;

  }

  String getCardType(int vipStatus) {
    if (vipStatus == 1) {
      return AppImagePath.player_card_type1;
    } else if (vipStatus == 2) {
      return AppImagePath.player_card_type2;
    } else if (vipStatus == 3) {
      return AppImagePath.player_card_type3;
    } else if (vipStatus == 4) {
      return AppImagePath.player_card_type4;
    } else if (vipStatus == 5) {
      return AppImagePath.player_card_type5;
    } else {
      return AppImagePath.player_card_type0;
    }
  }

  void onCityChange(String city) {
    cityName.value = city;
    if (releaseUserType == 1 || releaseUserType == 3) {
      EventBusInst.fire(CityNameEvent(city));
    }
  }

  void attention(bool attention) {
    Api.communityAttention(toUserId: userId, isAttention: attention)
        .then((value) {
      if (value) {
        isAttention.value = !attention;
        EventBusInst.fire(FollowEvent(userId, !attention));
      }
    });
  }

  toChat() {
    Get.toMessageDetail(conversationId: userId);
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}
