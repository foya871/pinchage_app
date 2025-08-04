/*
 * @Author: david wumingshi555888@gmail.com
 * @Date: 2025-05-11 10:22:07
 * @LastEditors: david wumingshi555888@gmail.com
 * @LastEditTime: 2025-05-11 10:30:29
 * @FilePath: /pinchage_app/lib/views/discovery/signin/exchange_record_page_controller.dart
 * @Description: 积分兑换记录
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/model/discovery/exchange_model.dart';
import 'package:pinchage_app/model/discovery/points_detail_model.dart';

import '../../../http/service/api_service.dart';

class ExchangeRecordPageController extends GetxController {
  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, PointsDetailModel> pagingController =
      PagingController(firstPageKey: 1);

  void pagingControllerListener(int pageKey) async {
    final data = await httpInstance.get(
        url: "checkin/rewardInfo",
        queryMap: {"type":3},
        complete: PointsDetailModel.fromJson);
    if (data != null && data.isNotEmpty && data.length == 10) {
      // List<dynamic> combined = _insertAds(data, pageKey);
      pagingController.appendPage(data, pageKey + 1);
    } else {
      pagingController.appendLastPage(data ?? []);
    }
  }

  @override
  void onInit() {
    pagingController.addPageRequestListener((pageKey) {
      pagingControllerListener(pageKey);
    });
    super.onInit();
  }
}
