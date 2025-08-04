import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/http/service/api_service.dart';

import '../../../model/mine/income_detail_model.dart';

class IncomeItemDetailPageController extends GetxController
    with GetTickerProviderStateMixin {
  final _pageSize = 20;
  final PagingController<int, IncomeDetailModel> pagingController =
      PagingController(firstPageKey: 1);

  var dataType = 1; // 1花苑列表购买详情，2帖子购买详情，
  var id = 0;

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onInit() {
    id = int.tryParse(Get.parameters['id'] ?? "0") ?? 0;
    dataType = int.tryParse(Get.parameters['dataType'] ?? "0") ?? 0;
    pagingController.addPageRequestListener((pageKey) {
      getIncomeCommunityDetail(pageKey);
    });
    super.onInit();
  }

  @override
  void onClose() {
    pagingController.dispose();
    super.onClose();
  }

  void getIncomeCommunityDetail(int pageKey) async {
    try {
      List<IncomeDetailModel>? result = [];
      if (dataType == 1) {
        result = await httpInstance.get(
          url: 'user/income/meetDetail',
          queryMap: {'meetUserId': id, 'page': pageKey, 'pageSize': _pageSize},
          complete: IncomeDetailModel.fromJson,
        );
      } else {
        result = await httpInstance.get(
          url: 'community/dynamic/user/purDetails',
          queryMap: {'dynamicId': id, 'page': pageKey, 'pageSize': _pageSize},
          complete: IncomeDetailModel.fromJson,
        );
      }
      result ??= [];
      final isLastPage = result.length < _pageSize;
      if (isLastPage) {
        pagingController.appendLastPage(result);
      } else {
        final nextPageKey = pageKey + 1;
        pagingController.appendPage(result, nextPageKey as int?);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
