import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/model/discovery/daily_Fit_model.dart';
import 'package:pinchage_app/model/discovery/score_exchange_model.dart';
import 'package:pinchage_app/services/user_service.dart';

import '../../../http/api/api.dart';
import '../../../model/discovery/check_in_model.dart';

class SigninController extends GetxController {
  RxInt currentIndex = 0.obs;
  final userService = Get.find<UserService>();
  Rx<CheckinModel> checkinModel = CheckinModel.fromJson({}).obs;

  final dailyFitList = <DailyFitModel>[].obs;
  final exchangeList = <ScoreExchangeModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    userService.updateAPIAssetsInfo();
    getDailyFitList();
    getExchangeList();
  }

  @override
  void onReady() {
    super.onReady();
    getCheckin();
  }

  void changeIndex(int index) {
    currentIndex.value = index;
  }

  Future<void> exchange(int index) async {
    if (index == 0) {
      // 每日观看1部探花实录视频
    } else {
      // 每日观看1部探花实录视频
    }
  }

  Future<void> getCheckin() async {
    final response = await Api.getCheckin();
    if (response != null) {
      checkinModel.value = response;
      await userService.updateAPIUserInfo();
      update();
    }
  }

  ///签到
  Future<bool> startSignin() async {
    try {
      final response = await Api.clickToCheckin();
      if (response) {
        await userService.updateAll();
        update();
        return true;
      }
      return false;
    } catch (e) {
      EasyToast.show("签到失败");
      return false;
    }
  }

  ///每日任务
  Future<void> getDailyFitList() async {
    final response = await Api.getDailyFitList();
    dailyFitList.value = response;
    update();
  }

  ///福利兑换
  Future<void> getExchangeList() async {
    final response = await Api.getExchangeList();
    exchangeList.value = response;
    update();
  }

  void clickExchange(ScoreExchangeModel exchangeList) async {
    SmartDialog.showLoading(msg: "操作中..");
    try {
      final response = await Api.clickExchange(exchangeList);
      SmartDialog.dismiss();
      if (response) {
        EasyToast.show("兑换成功");
        await userService.updateAll();
        update();
      }
    } catch (e) {
      SmartDialog.dismiss();
      EasyToast.show("兑换失败");
    }
  }
}
