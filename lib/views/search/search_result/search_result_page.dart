import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/search/search_result/search_result_page_controller.dart';
import 'package:pinchage_app/views/search/widget/broker_result.dart';

import '../../../components/tab_bar_indicator/tab_dot_indicator.dart';
import '../../../utils/color.dart';
import '../common_header.dart';
import '../widget/dynamic_result.dart';
import '../widget/tea_friends_result.dart';
import '../widget/video_result_page.dart';

class SearchResultPage extends GetView<SearchResultPageController> {
  const SearchResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(
          Icons.arrow_back_ios,
          color: Colors.black54,
          size: 20.r,
        ).onTap(() => Get.back()),
        titleSpacing: 0,
        title: SearchViewCommonHeader(
          editingController: controller.searchTextController,
          onSearch: controller.resetSearchKeyWord,
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 36.w,
            child: _buildTabBar(),
          ),
          5.verticalSpace,
          Expanded(
            child: TabBarView(
              controller: controller.tabController,
              children: [
                ///搜索类型：1-短视频，2-长视频，3-博主，4-商品，5-帖子
                Obx(() => VideoResultPage(keyWord: controller.keyWord.value)),
                Obx(() => TeaFriendsResult(
                      keyWord: controller.keyWord.value,
                      pageType: 2,
                    )),
                Obx(() => TeaFriendsResult(
                      keyWord: controller.keyWord.value,
                      pageType: 3,
                    )),
                Obx(() => TeaFriendsResult(
                      keyWord: controller.keyWord.value,
                      pageType: 4,
                    )),
                Obx(() => BrokerResult(keyWord: controller.keyWord.value)),
                Obx(() => DynamicResult(keyWord: controller.keyWord.value)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      controller: controller.tabController,
      tabs: controller.tabs,
      isScrollable: true,
      indicatorSize: TabBarIndicatorSize.label,
      tabAlignment: TabAlignment.start,
      dividerColor: COLOR.transparent,
      overlayColor: WidgetStateProperty.all(COLOR.transparent),
      labelStyle: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(fontSize: 16.sp),
      labelColor: COLOR.color_333333,
      unselectedLabelColor: COLOR.color_666666,
      labelPadding: EdgeInsets.symmetric(horizontal: 12.w),
      indicatorPadding: EdgeInsets.zero,
      indicator: TabDotIndicator(
          borderSide: BorderSide(color: Color(0xffc74e42), width: 10),
          indicatorWidth: 0,
          indicatorBottom: 25),
    );
  }

  Widget buildTab(String title, int index) {
    bool hasSelected = controller.tabController.index == index;
    return Tab(
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Text(title),
          // if (hasSelected)
          //   Positioned(
          //     right: -3,
          //     top: -3,
          //     child: Container(
          //       padding: EdgeInsets.all(5.w),
          //       decoration: BoxDecoration(
          //         color: Color(0xf1c74e42),
          //         shape: BoxShape.circle,
          //       ),
          //     ),
          //   ),
        ],
      ),
    );
  }
}
