import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../model/discovery/private_custom_model.dart';
import '../../../../utils/color.dart';
import 'private_custom_controller.dart';
import 'private_custom_item_cell.dart';

class PrivateCustomPage extends StatelessWidget {
  PrivateCustomPage({super.key});

  final PrivateCustomController controller = Get.put(PrivateCustomController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SafeArea(
          child: GetBuilder<PrivateCustomController>(builder: (controller) {
        return Column(
          children: [
            _buildFilterView(),
            Expanded(child: _buildListView()),
            _buildBottomView(),
          ],
        );
      })),
    );
  }

  /// 构建AppBar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text('私人定制'),
      elevation: 3.w,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.w),
        child: Container(
          height: 1.w,
          color: COLOR.color_F0F0F0,
        ),
      ),
    );
  }

  /// 构建筛选视图
  Widget _buildFilterView() {
    return Container(
      height: controller.addressList.length > 1 ? 100.w : 70.w,
      margin: EdgeInsets.only(left: 16.w, right: 16.w, top: 11.w),
      color: COLOR.color_F6F2EF,
      child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
        SizedBox(height: 8.w),
        controller.addressList.length > 1
            ? _buildTabBar(
                controller: controller.tabController_address,
                tabs: controller.addressList,
                onTap: controller.onAddressTap,
              )
            : const SizedBox(),
        SizedBox(height: 3.w),
        _buildTabBar(
          controller: controller.tabController_type,
          tabs: controller.typeList,
        ),
        SizedBox(height: 3.w),
        _buildTabBar(
          controller: controller.tabController_time,
          tabs: controller.timeList,
        ),
      ]),
    ).marginBottom(10.w);
  }

  /// 构建TabBar
  Widget _buildTabBar({
    required TabController controller,
    required List<String> tabs,
    Function(String)? onTap,
  }) {
    return Container(
      padding: EdgeInsets.only(left: 10.w),
      height: 27.w,
      alignment: Alignment.centerLeft,
      child: TabBar(
        isScrollable: true,
        labelPadding: EdgeInsets.only(right: 24.w),
        tabAlignment: TabAlignment.start,
        controller: controller,
        indicator: const BoxDecoration(color: COLOR.transparent),
        dividerColor: COLOR.transparent,
        labelStyle: TextStyle(
          fontSize: 12.w,
          color: COLOR.color_C74E42,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12.w,
          color: COLOR.color_666666,
        ),
        tabs: tabs.map((e) => Tab(text: e)).toList(),
        onTap: (index) {
          if (onTap != null) {
            onTap(tabs[index]);
          }
        },
      ),
    );
  }

  /// 构建列表视图
  Widget _buildListView() {
    return RefreshIndicator(
      onRefresh: () async {
        controller.pagingController.refresh();
      },
      child: PagedListView<int, PrivateCustomModel>(
        pagingController: controller.pagingController,
        builderDelegate: PagedChildBuilderDelegate<PrivateCustomModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return PrivateCustomItemCell(model: item);
          },
        ),
      ),
    );
  }

  /// 构建底部视图
  Widget _buildBottomView() {
    return Column(
      children: [
        Divider(height: 1.w, color: COLOR.color_F3EEEA),
        Container(
          height: 56.w,
          padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 6.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildBottomButton('发布需求', controller.onReleaseTap),
              _buildBottomButton('我的需求', controller.onMyDemandTap),
              _buildBottomButton('我的接单', controller.onMyOrderTap),
            ],
          ),
        ),
      ],
    );
  }

  /// 构建底部按钮
  Widget _buildBottomButton(String text, VoidCallback onTap) {
    return Container(
      width: 112.w,
      height: 44.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: COLOR.color_C74E42,
        borderRadius: BorderRadius.circular(24.w),
      ),
      child: TextView(
          text: text,
          color: COLOR.white,
          fontSize: 15.w,
          fontWeight: FontWeight.w500),
    ).onOpaqueTap(onTap);
  }
}
