import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/pay/model/gold_model.dart';
import 'package:pinchage_app/components/pay/model/vip_model.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:pinchage_app/utils/timer_utils.dart';
import 'package:pinchage_app/utils/utils.dart';

class VipWalletPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();
  late TabController tabController;
  List<String> tabs = const ['充值VIP', '金币充值'];
  int tabIndex = 0;
  RxList<VipModel> vipList = <VipModel>[].obs;
  RxMap<int, String> countdowns = <int, String>{}.obs;

  RxList<GoldModel> goldList = <GoldModel>[].obs;

  @override
  void onInit() {
    tabIndex = Get.arguments ?? 0;
    tabController =
        TabController(length: tabs.length, vsync: this, initialIndex: tabIndex);
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    userService.updateAPIAssetsInfo();
    _getVipCards();
  }

  _getVipCards() async {
    Api.getVipGoldCards().then((response) {
      if (response != null) {
        vipList.assignAll(response.vipCardList ?? []);
        if (vipList.isNotEmpty) {
          startTimer();
        }
        goldList.assignAll(response.goldVipList ?? []);
      }
    });
  }

  ///用户VIP身份：0：普通用户 1：月卡 2：年卡 3：永久 4：无限 5：SVIP
  getCardImagePath(int cardType) {
    switch (cardType) {
      case 1:
        return AppImagePath.mine_vip_card_type_1;
      case 2:
        return AppImagePath.mine_vip_card_type_2;
      case 3:
        return AppImagePath.mine_vip_card_type_3;
      case 4:
        return AppImagePath.mine_vip_card_type_4;
      case 5:
        return AppImagePath.mine_vip_card_type_5;
      case 7:
        return AppImagePath.mine_vip_card_type_7;
      default:
        return '';
    }
  }

  startTimer() {
    for (int i = 0; i < vipList.length; i++) {
      var item = vipList[i];
      var expiredTimeInSeconds = (item.expiredTime ?? 0) / 1000; // 将毫秒转换为秒

      if (expiredTimeInSeconds <= 0) continue;

      TimerUtils.instance.startTimer(
        taskId: "vip_$i",
        intervalSeconds: 1,
        totalSeconds: expiredTimeInSeconds.toInt(),
        startImmediately: true,
        isCountdown: true,
        resetIfExists: true,
        onTimerTick: (elapsedSeconds) {
          String formattedTime = Utils.convertSeconds(elapsedSeconds);
          countdowns[i] = formattedTime;
        },
        onTimerFinish: () {
          countdowns[i] = '';
          _getVipCards();
        },
      );
    }
  }
}
