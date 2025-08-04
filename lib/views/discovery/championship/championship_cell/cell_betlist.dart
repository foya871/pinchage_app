import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../components/text_view.dart';
import '../../../../http/api/api.dart';
import '../../../../model/discovery/winner_bet_model.dart';
import '../../../../utils/color.dart';

class CellBetList extends StatefulWidget {
  final int numberId;
  const CellBetList({super.key, required this.numberId});

  @override
  State<CellBetList> createState() => _CellBetListState();
}

class _CellBetListState extends State<CellBetList> {
  final _pageSize = 20;
  final PagingController<int, UserBetModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  void _initListData(int pageKey) {
    Api.getWinnerBetList(
            page: pageKey, pageSize: _pageSize, numberId: widget.numberId)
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
        _pagingController.refresh();
      },
      child: PagedListView<int, UserBetModel>(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<UserBetModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 140.w,
                  height: 20.w,
                  child: TextView(
                    text: item.nickName ?? '',
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                  ),
                ),
                SizedBox(
                  width: 80.w,
                  height: 20.w,
                  child: TextView(
                    text: Utils.dateFmt(item.recordAt ?? ''),
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 140.w,
                  height: 20.w,
                  child: TextView(
                    text: '${item.betPrice}金币',
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ).marginBottom(9.w);
          },
        ),
      ),
    );
  }
}
