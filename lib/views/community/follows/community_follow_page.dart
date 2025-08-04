import 'package:collection/collection.dart';
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../components/tab_bar_indicator/tab_dot_indicator.dart';
import '../list/community_list_page.dart';
import 'community_follow_page_controller.dart';

class CommunityFollowPage extends StatelessWidget {
  const CommunityFollowPage({super.key, required this.pageIndex});
  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    // controller.screenWidth.value = MediaQuery.of(context).size.width;
    return Scaffold(
        body: GetBuilder<CommunityFollowPageController>(
            init: CommunityFollowPageController(),
            builder: (controller) {
              return ExtendedNestedScrollView(
                  headerSliverBuilder: (ctx, __) {
                    return [
                      SliverToBoxAdapter(
                        child: controller.followList.isEmpty ? const SizedBox.shrink() :SizedBox(
                          height: 150.w,
                          child: ListView.separated(
                              padding: EdgeInsets.only(
                                  top: 10.w,
                                  left: 16.w,
                                  right: 16.w,
                                  bottom: 16.w),
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                var item = controller.followList[index];
                                return SizedBox(
                                  width: 64.w,
                                  height: 120.w,
                                  child: Column(
                                    children: [
                                      ImageView(
                                        src: item.logo ?? "",
                                        width: 64.w,
                                        height: 64.w,
                                        borderRadius:
                                            BorderRadius.circular(32.w),
                                      ).marginBottom(6.w).onTap(() =>
                                          Get.toUserDetail(
                                              userId: item.userId ?? 0)),
                                      TextView(
                                        text: item.nickName ?? "",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            color: COLOR.color_333333,
                                            fontSize: 13.w,
                                            fontWeight: FontWeight.w500),
                                      ).marginBottom(7.w),
                                      Container(
                                        width: 62.w,
                                        height: 28.w,
                                        decoration: BoxDecoration(
                                            color: item.attention == true
                                                ? COLOR.color_999999
                                                    .withOpacity(0.1)
                                                : COLOR.color_CF5140,
                                            borderRadius:
                                                BorderRadius.circular(20.r)),
                                        alignment: Alignment.center,
                                        child: Text(
                                          item.attention == true ? '已关注' : '关注',
                                          style: TextStyle(
                                              color: item.attention == true
                                                  ? COLOR.color_999999
                                                  : COLOR.white,
                                              fontSize: 12.w,
                                              height: 1),
                                        ),
                                      ).onOpaqueTap(() {
                                        controller.communityAttention(
                                            item.userId ?? 0,
                                            item.attention,
                                            index);
                                      }),
                                    ],
                                  ),
                                );
                              },
                              separatorBuilder: (ctx, index) =>
                                  20.horizontalSpace,
                              itemCount: controller.followList.length),
                        ),
                      ),
                      // SliverToBoxAdapter(
                      //   child: SizedBox(
                      //     height: 44.w,
                      //     child: _buildTabBar(controller),
                      //   ),
                      // )
                    ];
                  },
                  pinnedHeaderSliverHeightBuilder: () => 0.w,
                  body: Column(
                    children: [
                      SizedBox(
                        height: 36.w,
                        child: _buildTabBar(controller),
                      ),
                      Expanded(
                          child: NotificationListener<ScrollNotification>(
                              onNotification:
                                  (ScrollNotification notification) {
                                if (notification is OverscrollNotification) {
                                  if (controller.tabController.index ==
                                      controller.tabs.length - 1) {
                                    controller.parentTabCtr.animateTo(
                                        pageIndex + 1,
                                        duration:
                                        const Duration(milliseconds: 300));
                                  } else if (controller.tabController.index ==
                                      0 && pageIndex > 0) {
                                    // 向左边切换tab
                                    controller.parentTabCtr.animateTo(
                                        pageIndex - 1,
                                        duration:
                                        const Duration(milliseconds: 300));
                                  }
                                }
                                return true;
                              },
                              child: TabBarView(
                                controller: controller.tabController,
                                children:
                                    controller.tabs.mapIndexed((index, e) {
                                  ///帖子类型：1-最新，2-推荐，3-最热，4-精华，5-视频
                                  /// dataType 1：社区关注，2：社区推荐，3：社区分类，4：话题详情
                                  return CommunityListPage(
                                    key: PageStorageKey(
                                        "Page_follow_${index + 1}"),
                                    dataType: 1,
                                    loadType: index + 1,
                                  );
                                }).toList(),
                              )))
                    ],
                  ));
            }));
  }

  Widget _buildTabBar(CommunityFollowPageController controller) {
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
      indicator: const TabDotIndicator(
          borderSide: BorderSide(color: Color(0xffc74e42), width: 10),
          indicatorWidth: 0,
          indicatorBottom: 20),
    );
  }
}
