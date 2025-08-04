import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../http/service/api_service.dart';
import '../../../model/community/community_model.dart';
import '../../../model/discovery/broker_model.dart';
import '../../community/list/community_cell.dart';
import '../../discovery/you_xuan/merchant_view.dart';
import '../search_result/search_result_page_controller.dart';

class BrokerResult extends StatefulWidget {
  final String keyWord;

  const BrokerResult({
    super.key,
    required this.keyWord,
  });

  @override
  State<BrokerResult> createState() => _DynamicResultState();
}

class _DynamicResultState extends State<BrokerResult> {
  final controller = Get.find<SearchResultPageController>();

  final pageSize = 10;

  final searchType = 5; // 经纪人

  // final adPlace = AdPlaceNameEnum.VIDEO_LIST_INSERT;

  /// 长视频分页控制器
  final PagingController<int, BrokerModel> pagingController =
      PagingController(firstPageKey: 1);

  /// 长视频刷新控制器
  final EasyRefreshController refreshController = EasyRefreshController();

  @override
  void initState() {
    super.initState();
    pagingController.addPageRequestListener((pageKey) {
      longVideoPagingControllerListener(pageKey);
    });
  }

  @override
  void didUpdateWidget(BrokerResult oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.keyWord != widget.keyWord) {
      pagingController.refresh();
    }
  }

  Future<void> longVideoPagingControllerListener(int pageKey) async {
    try {
      debugPrint("longVideoPagingControllerListener: $pageKey");
      debugPrint("widget.keyWord: ${widget.keyWord}");

      final result = await httpInstance.get(
        url: controller.searchApiUrl,
        queryMap: {
          'searchWord': widget.keyWord,
          'searchType': searchType,
          'page': pageKey,
          'pageSize': pageSize
        },
        // complete: SearchVideoModel.fromJson,
      );
      List<dynamic> dynamicList = result["brokerList"] ?? [];
      List<BrokerModel> data =
          dynamicList.map((e) => BrokerModel.fromJson(e)).toList();

      if (data.isNotEmpty && data.length == pageSize) {
        pagingController.appendPage(data, pageKey + 1);
      } else {
        pagingController.appendLastPage(data);
      }
    } catch (e) {
      pagingController.error = e;
    }
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      controller: refreshController,
      onRefresh: () async => pagingController.refresh(),
      child: PagedListView<int, BrokerModel>(
        padding: const EdgeInsets.only(top: 10),
        addAutomaticKeepAlives: true,
        pagingController: pagingController,
        builderDelegate: PagedChildBuilderDelegate<BrokerModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return MerchantItem(broker: item).marginSymmetric(horizontal: 16.w);
          },
        ),
      ),
    );
  }
}
