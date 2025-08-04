import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../components/text_view.dart';
import '../../../../http/api/api.dart';
import '../../../../model/discovery/winner_bet_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/utils.dart';

class HistoryBetListPage extends StatefulWidget {
  const HistoryBetListPage({super.key, required this.numberType});
  final int numberType; // 1:小圈注场 2:中圈注场 3:大圈注场
  @override
  State<HistoryBetListPage> createState() => _HistoryBetListPageState();
}

class _HistoryBetListPageState extends State<HistoryBetListPage> {
  final _pageSize = 20;
  final PagingController<int, HistoryBetModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
  }

  void _initListData(int pageKey) {
    Api.getWinnerHistoryList(
            page: pageKey, pageSize: _pageSize, numberType: widget.numberType)
        .then((value) {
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
        _pagingController.refresh();
      },
      child: PagedListView<int, HistoryBetModel>(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<HistoryBetModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 73.w,
                  height: 20.w,
                  child: TextView(
                    text: '第${item.number}期',
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                  ),
                ),
                SizedBox(
                  width: 80.w,
                  height: 20.w,
                  child: TextView(
                    text: Utils.dateFmt(item.openDateAt ?? ''),
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  width: 84.w,
                  height: 20.w,
                  child: TextView(
                    text: item.winnerName ?? '',
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(
                  width: 68.w,
                  height: 20.w,
                  child: TextView(
                    text: '${item.totalInBet}金币',
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                    textAlign: TextAlign.right,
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
