import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_more.dart';
import 'package:pinchage_app/components/short_widget/video_base_or_ad_cell.dart';
import 'package:pinchage_app/model/community/community_model.dart';
import 'package:pinchage_app/model/video_base_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/community/list/community_cell.dart';

import 'mine_publish_page_controller.dart';

class MinePublishPage extends GetView<MinePublishPageController> {
  const MinePublishPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的发布')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Column(
      children: [
        _buildTabBar(),
        Expanded(
          child: TabBarView(
            controller: controller.tabController,
            children: [
              _buildContentView(2).keepAlive,
              _buildContentView(1).keepAlive,
              _buildContentView(3).keepAlive,
            ],
          ),
        ),
      ],
    );
  }

  _buildTabBar() {
    final style = TextStyle(fontSize: 12.w);
    return Container(
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.tabs
            .map((e) => Tab(text: e.item1).paddingHorizontal(10.w))
            .toList(),
        isScrollable: true,
        indicatorColor: Colors.white,
        tabAlignment: TabAlignment.center,
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.white,
        labelStyle: style,
        unselectedLabelColor: COLOR.color_8e8e93,
        unselectedLabelStyle: style,
        indicator: BoxDecoration(
            color: COLOR.themeSelectedColor,
            borderRadius: BorderRadius.circular(25.w)),
        indicatorPadding: EdgeInsets.symmetric(vertical: 7.w),
        dividerHeight: 0,
      ),
    );
  }

  Widget _buildContentView(int status) {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(status: status, isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpData(status: status, isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingControllers[status]!,
        builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => CommunityCell(model: value),
        ),
        separatorBuilder: (context, index) => 20.verticalSpace,
      ),
    );
  }
}
