import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../../../components/keep_alive_wrapper.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../http/service/api_service.dart';
import '../../../model/mine/income_list_model.dart';
import '../../../utils/color.dart';

class IncomeListPage extends StatefulWidget {
  const IncomeListPage({
    super.key,
    required this.dataType,
    required this.dateTime,
  });

  final int dataType; // 页面类型 1:花苑收益； 2：帖子收益
  final DateTime dateTime; // 查询时间

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<IncomeListPage> {
  final _pageSize = 20;
  final PagingController<int, IncomeListModel> _pagingController =
      PagingController(firstPageKey: 1);
  StreamSubscription? subscription;

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    subscription?.cancel();
    _pagingController.dispose();
  }

  @override
  void didUpdateWidget(IncomeListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dateTime != widget.dateTime) {
      _pagingController.refresh();
    }
  }

  Future _initListData(int pageKey) async {
    List<IncomeListModel>? result = [];

    try {
      result = await httpInstance.get(
        url: 'user/income',
        queryMap: {
          'incomeType': widget.dataType,
          'date': widget.dateTime,
          'page': pageKey,
          'pageSize': _pageSize
        },
        complete: IncomeListModel.fromJson,
      );
      result ??= [];
      final isLastPage = result.length < _pageSize;
      if (isLastPage) {
        _pagingController.appendLastPage(result);
      } else {
        final nextPageKey = pageKey + 1;
        _pagingController.appendPage(result, nextPageKey as int?);
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: () async => _pagingController.refresh(),
        child: PagedListView<int, IncomeListModel>(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<IncomeListModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return _buildItem(item);
            },
          ),
        ),
      ),
    );
  }

  _buildItem(IncomeListModel item) {
    return Container(
      decoration: BoxDecoration(
          color: COLOR.color_999999.withOpacity(0.1),
          borderRadius: BorderRadius.circular(6.w)),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.w),
      margin: EdgeInsets.only(bottom: 10.w),
      child: Row(
        children: [
          ImageView(
            src: item.image ?? "",
            width: 70.w,
            height: 70.w,
            borderRadius: BorderRadius.circular(4.w),
          ),
          10.horizontalSpace,
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: item.name ?? "",
                color: COLOR.color_333333,
                fontSize: 14.w,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              4.verticalSpaceFromWidth,
              TextView(
                text: Utils.dateFmt(item.createdAt ?? '',
                    ['yyyy', '.', 'mm', '.', 'dd', ' ', 'HH', ':', 'mm']),
                color: COLOR.color_999999,
                fontSize: 12.w,
              ),
              4.verticalSpaceFromWidth,
              Row(
                children: [
                  TextView(
                    text: "总收益：",
                    color: COLOR.color_999999,
                    fontSize: 12.w,
                  ),
                  TextView(
                    text: "${item.gold ?? 0}金币",
                    color: COLOR.color_c74e42,
                    fontSize: 12.w,
                  ),
                ],
              )
            ],
          )),
          5.horizontalSpace,
          TextView(
            text: "查看详情>",
            color: COLOR.color_666666,
            fontSize: 12.w,
          ),
        ],
      ),
    ).onTap(() {
      Get.toIncomeItemDetail(id: item.id ?? 0, dataType: widget.dataType);
    });
  }
}
