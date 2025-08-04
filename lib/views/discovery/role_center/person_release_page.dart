import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/http/api/api.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../model/community/meet_user_model.dart';
import '../pin_cha/tea_friends_cell.dart';

class PersonReleasePage extends StatefulWidget {
  const PersonReleasePage(
      {super.key, required this.userId, required this.releaseUserType});
  final int userId;
  final int releaseUserType;

  @override
  State<PersonReleasePage> createState() => _PersonReleasePageState();
}

class _PersonReleasePageState extends State<PersonReleasePage> {
  final _pageSize = 20;
  final PagingController<int, MeetUserModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  void _initListData(int pageKey) {
    Api.getUserReleaseList(
      userId: widget.userId,
      page: pageKey,
      pageSize: _pageSize,
      releaseUserType: widget.releaseUserType,
    ).then((value) {
      if (value.length < _pageSize) {
        _pagingController.appendLastPage(value);
      } else {
        _pagingController.appendPage(value, pageKey + 1);
      }
    });
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        // 下拉刷新
        _pagingController.refresh();
      },
      child: PagedListView<int, MeetUserModel>(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<MeetUserModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return TeaFriendsCell(
              model: item,
              type: TeaCellType.share,
            );
          },
        ),
      ),
    );
  }
}
