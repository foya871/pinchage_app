import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/keep_alive_wrapper.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../event_bus/event_bus.dart';
import '../../../http/api/api.dart';
import '../../../model/community/community_info_model.dart';
import '../../../model/community/community_model.dart';
import 'community_cell.dart';

class CommunityListPage extends StatefulWidget {
  const CommunityListPage({
    super.key,
    required this.dataType,
    required this.loadType,
    this.topicName,
    this.classifyName,
  });

  /// 123 社区 1：关注，2：推荐，3：分类classifyName的tab
  /// 1和2需传regularClassifyType 参数
  /// 3接口需传classifyName 参数
  /// 4：话题详情 传 topic
  final int dataType; // 页面类型 1:社区列表； 2：话题详情列表
  final int loadType;
  final String? topicName;
  final String? classifyName;

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage> {
  final _pageSize = 20;
  final PagingController<int, CommunityModel> _pagingController =
      PagingController(firstPageKey: 1);

  StreamSubscription? subscription;

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
    subscription = EventBusInst.listen<FollowEvent>((event) {
      _pagingController.itemList?.forEach((e) {
        if (e.userId == event.toUserId) {
          e.isAttention = event.isAttention;
        }
      });
      setState(() {});
    });
  }

  @override
  void dispose() {
    super.dispose();
    subscription?.cancel();
    _pagingController.dispose();
  }

  Future _initListData(int pageKey) async {
    List<CommunityModel>? result = [];
    if (widget.dataType == 1 || widget.dataType == 2) {
      result = await Api.getRecommendDynamicList(
        loadType: widget.loadType,
        regularClassifyType: widget.dataType,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 3) {
      result = await Api.getDynamicList(
        loadType: widget.loadType,
        classify: widget.classifyName ?? "",
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 4) {
      result = await Api.getTopicDynamicList(
        loadType: widget.loadType,
        topic: widget.topicName ?? '',
        page: pageKey,
        pageSize: _pageSize,
      );
    }

    result ??= [];

    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        onRefresh: () async => _pagingController.refresh(),
        child: PagedListView<int, CommunityModel>(
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) {
              return CommunityCell(
                model: item,
                isNeedNotify: true,
              );
            },
          ),
        ),
      ),
    );
  }
}
