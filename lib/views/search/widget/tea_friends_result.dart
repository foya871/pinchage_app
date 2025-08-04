import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../http/service/api_service.dart';
import '../../../model/community/meet_user_model.dart';
import '../../discovery/pin_cha/tea_friends_cell.dart';
import '../search_result/search_result_page_controller.dart';

class TeaFriendsResult extends StatefulWidget {
  final String keyWord;
  final int pageType;

  const TeaFriendsResult(
      {super.key, required this.keyWord, required this.pageType});

  @override
  State<TeaFriendsResult> createState() => _ChitChatResultState();
}

class _ChitChatResultState extends State<TeaFriendsResult> {
  final controller = Get.find<SearchResultPageController>();

  final pageSize = 10;

  late int searchType;

  /// 分页控制器
  final PagingController<int, MeetUserModel> _pagingController =
      PagingController(firstPageKey: 1);

  /// 刷新控制器
  final EasyRefreshController refreshController = EasyRefreshController();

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
      List<dynamic> meetUserList = result["meetUserList"] ?? [];
      List<MeetUserModel> data =
          meetUserList.map((e) => MeetUserModel.fromJson(e)).toList();
      if (data.isNotEmpty && data.length == pageSize) {
        _pagingController.appendPage(data, pageKey + 1);
      } else {
        _pagingController.appendLastPage(data);
      }
    } catch (e) {
      _pagingController.error = e;
    }
  }

  List<dynamic> _insertAds<T>(List<T> items, int pageKey, {int interval = 0}) {
    if (interval == 0) {
      return items;
    }
    List<dynamic> combined = [];
    int offset = pageKey * 10; // 假设每页固定数量
    for (int i = 0; i < items.length; i++) {
      combined.add(items[i]);
      int globalIndex = offset + i;
      if ((globalIndex + 1) % interval == 0) {
        // 每5个普通项后插入广告
        combined.add(null);
      }
    }
    return combined;
  }

  @override
  void initState() {
    super.initState();
    searchType = widget.pageType;
    _pagingController.addPageRequestListener((pageKey) {
      longVideoPagingControllerListener(pageKey);
    });
  }

  @override
  void didUpdateWidget(TeaFriendsResult oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.keyWord != widget.keyWord) {
      _pagingController.refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      controller: refreshController,
      onRefresh: () async {
        await longVideoPagingControllerListener(1);
      },
      child: PagedListView<int, MeetUserModel>.separated(
        padding: EdgeInsets.only(top: 7.w),
        addAutomaticKeepAlives: true,
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<MeetUserModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return TeaFriendsCell(
              model: item,
              type: searchType == 2
                  ? TeaCellType.share
                  : searchType == 3
                      ? TeaCellType.person
                      : TeaCellType.store,
            );
          },
        ),
        separatorBuilder: (BuildContext context, int index) => SizedBox(
          height: 10.w,
        ),
      ),
    );
  }
}
