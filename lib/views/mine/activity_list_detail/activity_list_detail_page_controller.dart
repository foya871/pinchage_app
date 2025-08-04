import 'dart:convert';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_controller.dart';

import '../../../model/community/activity_list_page_model.dart'
    show ActivityListPageModel;

class ActivityListDetailPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  var title = '活动中心'.obs;
  final String getParameters = Get.parameters['title'] ?? "我的解锁";

  Rx<ActivityListPageModel> activityListPageModel = ActivityListPageModel().obs;
  RxBool isLoaded = false.obs;

  @override
  void onInit() {
    super.onInit();
    String model = Get.parameters["model"] ?? "";
    Get.log("============+>获得数据 $model");
    activityListPageModel.value =
        ActivityListPageModel.fromJson(jsonDecode(model));
    update();
  }

  void initDatas() {}

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    return await fetchDataByTitle();
  }

  @override
  Future<IndicatorResult> onLoad() async {
    return IndicatorResult.success;
  }

  Future<IndicatorResult> fetchDataByTitle() async {
    return IndicatorResult.success;
  }
}
