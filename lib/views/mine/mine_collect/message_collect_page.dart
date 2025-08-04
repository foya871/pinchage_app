import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_more.dart';
import 'package:pinchage_app/components/short_widget/video_base_cell.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/notice/notice_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/community/list/community_cell.dart';
import 'package:pinchage_app/views/discovery/pin_cha/tea_friends_cell.dart';
import 'package:pinchage_app/views/mine/mine_collect/message_collect_controller.dart';
import 'package:pinchage_app/views/mine/my_publish/my_publish_controller.dart';
import 'package:pinchage_app/views/mine/my_publish/widget/my_publish_cell1.dart';

class MessageCollectPage extends GetView<MessageCollectController> {
  final _pageSize = 40;
  final PagingController<int, NoticeModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    List<NoticeModel>? result = await Api.getCollectNotice(
      informationType: 6,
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
          '收藏',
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

  _buildTabBar() {
    final style = TextStyle(fontSize: 13.w);
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs.map((e) {
          return Tab(text: e.$1);
        }).toList(),
        isScrollable: true,
        indicatorColor: Colors.white,
        tabAlignment: TabAlignment.center,
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        labelStyle: style,
        unselectedLabelColor: COLOR.color_666666,
        unselectedLabelStyle: style,
        indicator: BoxDecoration(
            color: COLOR.themeSelectedColor,
            borderRadius: BorderRadius.circular(25.w)),
        indicatorPadding: EdgeInsets.symmetric(vertical: 7.w),
        dividerHeight: 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildTabBar(),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                _buildBodyView(1).keepAlive,
                _buildBodyView(2).keepAlive,
                _buildBodyView(3).keepAlive,
                _buildBodyView(4).keepAlive,
                _buildBodyView(5).keepAlive,
                _buildBodyView(6).keepAlive,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildListView(int tabIndex) {
    return PagedListView.separated(
      pagingController: controller.pagingControllers[tabIndex]!,
      // padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) {
          return TeaFriendsCell(
            model: value,
            type: tag == 'share'
                ? TeaCellType.share
                : tag == 'person'
                    ? TeaCellType.person
                    : TeaCellType.store,
          );
        },
      ),
      separatorBuilder: (context, index) => 10.verticalSpace,
    );
  }

  Widget _buildBodyView(int tabIndex) {
    return EasyRefresh(
        controller: controller.refreshController,
        refreshOnStart: true,
        onRefresh: () async {
          controller.getHttpData(isRefresh: true, tabIndex: tabIndex);
        },
        onLoad: () async {
          controller.getHttpData(isRefresh: false, tabIndex: tabIndex);
        },
        child: [1, 4, 5].contains(tabIndex)
            ? _buildGridView(tabIndex)
            : buildListView(tabIndex));
  }

  _buildGridView(int tabIndex) {
    return PagedGridView(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) {
          if (tabIndex == 1) {
            //短视频
            return VideoBaseCell.small(
              video: value,
              showTopLeftBanner: false,
              showTopRightBanner: false,
            );
          }
          if (tabIndex == 2) {
            //茶贴
            return MyPublishCell1(model: value);
          }
          if (tabIndex == 3) {
            //漫画
            return CommunityCell(
              model: value,
              isNeedNotify: true,
            );
          }
          if (tabIndex == 5) {
            //写真
            // return PortrayCell(portray: value);
          }
          if (tabIndex == 6) {
            //小说
            // return NovelCell(novel: value);
          }
          return const SizedBox.shrink();
        },
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: tabIndex == 1 || tabIndex == 2 ? 2 : 3,
        mainAxisSpacing: 5.w,
        crossAxisSpacing: 5.w,
        childAspectRatio: tabIndex == 1 ? 180.w / 140.w : 0.6,
      ),
    );
  }

  buildSelectBtn(List<String> list) {
    return GetBuilder<MyPublishPageController>(builder: (controller) {
      return Container(
        padding: EdgeInsets.only(top: 8.w, left: 24.w),
        child: Row(
          children: list
              .map((e) => GestureDetector(
                    onTap: () {
                      controller.setListIndex(list, list.indexOf(e));
                    },
                    child: Container(
                      height: 22.w,
                      alignment: Alignment.center,
                      child: Row(
                        children: [
                          Text(
                            e,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 13.w,
                                fontWeight: controller.index == list.indexOf(e)
                                    ? FontWeight.w600
                                    : FontWeight.w300,
                                color: controller.index == list.indexOf(e)
                                    ? COLOR.color_333333
                                    : COLOR.color_666666.withAlpha(180)),
                          ),
                          SizedBox(
                            width: 16.w,
                          ),
                        ],
                      ),
                    ),
                  ))
              .toList(),
        ),
      );
    });
  }
}
