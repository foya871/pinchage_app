import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/community/topic/topic_detail_page_controller.dart';

import '../../../components/tab_bar_indicator/tab_dot_indicator.dart';
import '../../../utils/color.dart';
import '../list/community_list_page.dart';

class TopicDetailPage extends GetView<TopicDetailPageController> {
  const TopicDetailPage({super.key});

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        leading: Icon(
          Icons.arrow_back_ios,
          color: COLOR.color_333333,
          size: 20.r,
        ).onTap(() => Get.back()),
        backgroundColor: COLOR.transparent,
        title: Obx(
          () => Text(
            '#${controller.topicName.value}',
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 17.w,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        centerTitle: true,
      );

  Widget _buildTabBar() {
    return TabBar(
      padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 10.w),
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
          borderSide: BorderSide(color: COLOR.color_C74E42, width: 10.w),
          indicatorWidth: 0,
          indicatorBottom: 20.w),
    );
  }

  _buildTabBarView() {
    return Obx(() {
      return TabBarView(
        controller: controller.tabController,
        children: controller.tabs.mapIndexed((index, e) {
          ///帖子类型：1-最新，2-推荐，3-最热，4-精华，5-视频
          /// dataType 1：社区关注，2：社区推荐，3：社区分类，4：话题详情
          return CommunityListPage(
            dataType: 4,
            loadType: index + 1,
            topicName: controller.topicName.value,
          );
        }).toList(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: <Widget>[
          Divider(
            color: COLOR.color_F5F5F5,
            thickness: 1.w,
            height: 0.w,
          ),
          SizedBox(
            height: 36.w,
            child: _buildTabBar(),
          ),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    );
  }
}
