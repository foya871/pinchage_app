import 'dart:async';

import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../event_bus/event_bus.dart';
import '../../../http/api/api.dart';
import '../../../model/community/community_model.dart';
import '../../community/list/community_cell.dart';

class CommunityPersonPage extends StatefulWidget {
  const CommunityPersonPage({super.key, required this.userId});
  final int userId;

  @override
  State<CommunityPersonPage> createState() => _CommunityPersonPageState();
}

class _CommunityPersonPageState extends State<CommunityPersonPage> {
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

  void _initListData(int pageKey) {
    Api.getUserDynamicLists(
            userId: widget.userId,
            page: pageKey,
            pageSize: _pageSize,
            status: 2)
        .then((value) {
      if (value.length < _pageSize) {
        _pagingController.appendLastPage(value);
      } else {
        _pagingController.appendPage(value, pageKey + 1);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        // 下拉刷新
        _pagingController.refresh();
      },
      child: PagedListView<int, CommunityModel>(
        padding: EdgeInsets.zero,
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
    );
  }

  @override
  void dispose() {
    subscription?.cancel();
    super.dispose();
  }
}
