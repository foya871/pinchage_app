import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/my_publish/widget/my_publish_cell1.dart'
    show MyPublishCell1;
import '../../../components/comics_cell.dart' show ComicsCell;
import '../../../components/compensation_cell/compensation_item_cell.dart'
    show CompensationItemCell;
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../components/short_widget/video_base_cell.dart'
    show VideoBaseCell;
import '../../../utils/color.dart';
import '../../community/list/community_cell.dart';
import 'my_publish_controller.dart';

class MyPublishPage extends GetView<MyPublishPageController> {
  const MyPublishPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("我的发布")),
      body: Column(
        children: [
          _buildTabBar(),
          buildSelectBtn(["已通过", "审核中", "未通过"]),
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                _buildBodyView(1).keepAlive,
                _buildBodyView(2).keepAlive,
                _buildBodyView(3).keepAlive,
              ],
            ),
          ),
        ],
      ),
    );
  }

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
      child:
          tabIndex == 3 ? _buildListView(tabIndex) : _buildGridView(tabIndex),
    );
  }

  _buildListView(int tabIndex) {
    return PagedListView.separated(
      pagingController: controller.pagingControllers[tabIndex]!,
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.w),
      builderDelegate: PagedChildBuilderDelegate<dynamic>(
        firstPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
        noMoreItemsIndicatorBuilder: (context) => const NoMore(),
        noItemsFoundIndicatorBuilder: (context) => const NoData(),
        itemBuilder: (context, value, index) => CommunityCell(model: value),
      ),
      separatorBuilder: (context, index) => 10.verticalSpace,
    );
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
            //茶贴
            return MyPublishCell1(model: value);
          }
          if (tabIndex == 2) {
            //短视频
            return VideoBaseCell.bigVertical(video: value);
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
        childAspectRatio: tabIndex == 1 ? 180.0 / 280.0 : 0.6,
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
