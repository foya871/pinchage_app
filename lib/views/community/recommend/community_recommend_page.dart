import 'package:collection/collection.dart';
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/ad_banner/ad_banner.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../assets/styles.dart';
import '../../../components/tab_bar_indicator/tab_dot_indicator.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/enum.dart';
import '../list/community_list_page.dart';
import 'community_recommend_page_controller.dart';

class CommunityRecommendPage extends StatelessWidget {
  const CommunityRecommendPage(
      {super.key, required this.classifyName, required this.pageIndex});

  final String classifyName;
  final int pageIndex;

  @override
  Widget build(BuildContext context) {
    // controller.screenWidth.value = MediaQuery.of(context).size.width;
    return Scaffold(
        body: GetBuilder<CommunityRecommendPageController>(
            init: CommunityRecommendPageController(classifyName),
            tag: "page_$classifyName",
            id: "page_$classifyName",
            builder: (controller) {
              return ExtendedNestedScrollView(
                  headerSliverBuilder: (ctx, __) {
                    return [
                      SliverToBoxAdapter(
                          child:
                              const AdBanner(adress: AdPlaceNameEnum.BT_BANNER)
                                  .marginOnly(
                                      top: 6.w,
                                      bottom: 10.w,
                                      left: 16.w,
                                      right: 16.w)),
                      SliverToBoxAdapter(
                        child: Obx(() {
                          return controller.topics.isNotEmpty
                              ? Wrap(
                                      spacing: 7.w,
                                      runSpacing: 7.w,
                                      children: controller.topics
                                          .asMap()
                                          .entries
                                          .map((e) {
                                        var model = e.value;
                                        return Stack(
                                          children: <Widget>[
                                            ImageView(
                                              src: model.logo ?? '',
                                              width: 118.w,
                                              height: 50.w,
                                              borderRadius:
                                                  Styles.borderRadius.m,
                                            ),
                                            Positioned(
                                              top: 0,
                                              bottom: 0,
                                              left: 0,
                                              right: 0,
                                              child: ImageView(
                                                src: AppImagePath
                                                    .community_topic_shadow,
                                                width: 118.w,
                                                height: 50.w,
                                                borderRadius:
                                                    Styles.borderRadius.m,
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              bottom: 0,
                                              left: 0,
                                              right: 0,
                                              child: Center(
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: <Widget>[
                                                    Text(
                                                      model.name ?? '',
                                                      style: TextStyle(
                                                        color: COLOR.white,
                                                        fontSize: 14.w,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                    Text(
                                                      '${model.postNum ?? 0}个帖子',
                                                      style: TextStyle(
                                                        color: COLOR.white,
                                                        fontSize: 12.w,
                                                      ),
                                                    ).marginOnly(top: 1.w),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ).onOpaqueTap(() {
                                          Get.toTopicDetail(
                                              topic: model.name ?? '');
                                        });
                                      }).toList())
                                  .marginOnly(
                                      left: 16.w, right: 16.w, bottom: 10.w)
                              : const SizedBox.shrink();
                        }),
                      )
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
                                // if (notification is OverscrollNotification) {
                                //   // 向右边切换tab
                                //   if (controller.tabController.index ==
                                //       controller.tabs.length - 1) {
                                //     controller.parentTabCtr.animateTo(
                                //         pageIndex + 1,
                                //         duration:
                                //             const Duration(milliseconds: 300));
                                //   } else if (controller.tabController.index ==
                                //       0) {
                                //     // 向左边切换tab
                                //     controller.parentTabCtr.animateTo(
                                //         pageIndex - 1,
                                //         duration:
                                //             const Duration(milliseconds: 300));
                                //   }
                                // }
                                return true;
                              },
                              child: TabBarView(
                                controller: controller.tabController,
                                children:
                                    controller.tabs.mapIndexed((index, e) {
                                  ///帖子类型：1-最新，2-推荐，3-最热，4-精华，5-视频
                                  return CommunityListPage(
                                    key: PageStorageKey(
                                        "Page_${classifyName}_${index + 1}"),
                                    dataType: classifyName == '推荐' ? 2 : 3,
                                    loadType: index + 1,
                                    classifyName: classifyName,
                                  );
                                }).toList(),
                              )))
                    ],
                  ));
            }));
  }

  Widget _buildTabBar(CommunityRecommendPageController controller) {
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
}
