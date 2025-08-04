import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/keep_alive_wrapper.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_more.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/notice/notice_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/views/mine/message_information/message_evaluate_cell.dart';

class MessageEvaluatePage extends StatefulWidget {
  const MessageEvaluatePage({super.key});

  @override
  State createState() => _MessageEvaluatePageState();
}

class _MessageEvaluatePageState extends State<MessageEvaluatePage> {
  final _pageSize = 40;
  final PagingController<int, NoticeModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  Future _initListData(int pageKey) async {
    List<NoticeModel>? result = await Api.getCollectNotice(
      informationType: 4,
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.color_333333),
        backgroundColor: COLOR.transparent,
        title: Text(
          '评价',
          style: TextStyle(
            color: COLOR.color_333333,
            fontSize: 18.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.w),
          child: Divider(
            color: const Color(0x15000026),
            thickness: 1.w,
            height: 1.w,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: KeepAliveWrapper(
        child: RefreshIndicator(
          onRefresh: () => Future.sync(
            () => _pagingController.refresh(),
          ),
          child: PagedListView<int, NoticeModel>(
            padding: EdgeInsets.only(top: 18.w),
            addAutomaticKeepAlives: true,
            pagingController: _pagingController,
            builderDelegate: PagedChildBuilderDelegate<NoticeModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return MessageEvaluateCell(model: item);
              },
            ),
          ),
        ),
      ),
    );
  }
}
