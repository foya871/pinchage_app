import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:pinchage_app/http/service/api_service.dart';
import 'package:pinchage_app/model/mine/fans_follower_model.dart';
import 'package:pinchage_app/model/mine/official_community_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_controller.dart';

import '../../../model/community/activity_list_page_model.dart'
    show ActivityListPageModel;
import '../../../model/community/meet_user_model.dart'
    show ActivityListPageModel;
import '../../../model/community/my_unlock_model.dart'
    show ActivityListPageModel;

class ActivityListPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  var title = '活动中心'.obs;
  final String getParameters = Get.parameters['title'] ?? "我的解锁";

  RxList<ActivityListPageModel> list = <ActivityListPageModel>[].obs;
  RxBool isLoaded = false.obs;
  @override
  void onInit() {
    super.onInit();
    initData();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    list.clear();
    return await initData();
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await initData();
  }

  Future<IndicatorResult> initData() async {
    Get.log("==========>getFans");

    try {
      final List<ActivityListPageModel> response = await httpInstance.get<ActivityListPageModel>(
          url: 'activity/getHistoryActivityList',
          queryMap: {
            'page': page,
            'pageSize': 20,
          },
          complete: ActivityListPageModel.fromJson);
      isLoaded.value = true;

      if (response.isNotEmpty) {
        list.addAll(response);
        return IndicatorResult.success;
      }
      return IndicatorResult.noMore;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
