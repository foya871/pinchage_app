import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:pinchage_app/http/service/api_service.dart';
import 'package:pinchage_app/model/mine/fans_follower_model.dart';
import 'package:pinchage_app/model/mine/official_community_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_controller.dart';

import '../../../../model/community/meet_user_model.dart' show MyUnlockModel;
import '../../../../model/community/my_unlock_model.dart' show MyUnlockModel;

class MyUnlockPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  var title = '我的解锁'.obs;
  final String getParameters = Get.parameters['title'] ?? "我的解锁";

  RxList<MyUnlockModel> list = <MyUnlockModel>[].obs;
  RxBool isLoaded = false.obs;
  @override
  void onInit() {
    super.onInit();
    initDatas();
  }

  void initDatas() {
    title.value = getParameters;
    fetchData();
  }

  void fetchData() {
    getFans();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    list.clear();
    return await fetchDataByTitle();
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getFans();
  }

  Future<IndicatorResult> fetchDataByTitle() async {
    return await getFans();
  }

  Future<IndicatorResult> getFans() async {
    try {
      final response = await httpInstance.get(
          url: 'user/meet/userUnLockList',
          queryMap: {
            'page': page,
            'pageSize': 20,
          },
          complete: MyUnlockModel.fromJson);
      isLoaded.value = true;
      if (response != null) {
        list.addAll(response);
        return IndicatorResult.success;
      }
      return IndicatorResult.noMore;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> getFollowers() async {
    try {
      final response = await httpInstance.get(
        url: 'user/attentionList',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: MyUnlockModel.fromJson,
      );
      isLoaded.value = true;
      if (response != null) {
        list.addAll(response);
        return IndicatorResult.success;
      }
      return IndicatorResult.noMore;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
