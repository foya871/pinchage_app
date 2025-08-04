import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/discovery/integral_detail_list_model.dart';
import '../../../model/discovery/points_detail_model.dart';


class PointsDetailController extends GetxController {
  final PagingController<int, IntegralDetailListModel> pagingController =
      PagingController(firstPageKey: 1);

  @override
  void onReady() {
    pagingController.addPageRequestListener((page) {
      _queryUserList(page);
    });
    _queryUserList(1);
    super.onReady();
  }

  @override
  onClose() {
    pagingController.dispose();
    super.onClose();
  }

  // 积分列表
  Future<void> _queryUserList(int page) async {
    final data = await httpInstance.get(
        url: "user/integral/detail",
        queryMap: {"type":3},
        complete: IntegralDetailListModel.fromJson);
    if (data != null && data.isNotEmpty && data.length == 20) {
      // List<dynamic> combined = _insertAds(data, pageKey);
      pagingController.appendPage(data, page + 1);
    } else {
      pagingController.appendLastPage(data ?? []);
    }
  }
}
