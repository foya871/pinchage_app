import 'package:collection/collection.dart';
import 'package:date_format/date_format.dart';
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/my_income/income_list_page.dart';
import 'package:pinchage_app/views/mine/my_income/my_income_page_controller.dart';

import '../../../utils/logger.dart';
import 'dialog/select_date_dialog.dart';

class MyIncomePage extends StatelessWidget {
  MyIncomePage({super.key}) : controller = Get.find<MyIncomePageController>();
  MyIncomePageController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBarView(
          titleText: "我的收益",
          actions: [
            TextView(
              text: "筛选",
              color: COLOR.color_333333,
              fontSize: 14.w,
              fontWeight: FontWeight.w400,
            ).marginOnly(right: 16.w).onTap(() async {
              final result =
                  await SelectDateDialog(style: DateTimeStyle.yearMonth).show();
              logger.i("result = ${result.toString()}");
              if (result == null) return;
              controller.dateTime.value = DateTime.parse(
                  formatDate(result, const ['yyyy', '-', 'mm', '-', 'dd']));
            })
          ],
        ),
        body: GetBuilder<MyIncomePageController>(
            init: controller,
            builder: (controller) {
              return ExtendedNestedScrollView(
                  headerSliverBuilder: (ctx, __) {
                    return [
                      SliverToBoxAdapter(
                          child: Container(
                        decoration: BoxDecoration(
                            color: COLOR.color_C74E42,
                            borderRadius: BorderRadius.circular(12.w)),
                        height: 120.w,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Expanded(
                                child: Column(
                              children: [
                                TextView(
                                  text: "今日收益（金币）",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 14.w),
                                ),
                                5.verticalSpaceFromWidth,
                                TextView(
                                  text: "${controller.todayIncome}",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 30.w,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ).marginTop(24.w)),
                            Container(
                              margin: EdgeInsets.only(bottom: 10.w),
                              width: 1,
                              height: 41.w,
                              color: Colors.white,
                            ),
                            Expanded(
                                child: Column(
                              children: [
                                TextView(
                                  text: "总收益（金币）",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 14.w),
                                ),
                                5.verticalSpaceFromWidth,
                                TextView(
                                  text: "${controller.totalIncome}",
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 30.w,
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ).marginTop(24.w))
                          ],
                        ),
                      ).marginSymmetric(horizontal: 16.w, vertical: 10.w)),
                    ];
                  },
                  pinnedHeaderSliverHeightBuilder: () => 0.w,
                  body: Column(
                    children: [
                      SizedBox(
                        height: 44.w,
                        child: _buildTabBar(controller),
                      ),
                      Expanded(
                          child: TabBarView(
                        controller: controller.tabController,
                        children: controller.tabs.mapIndexed((index, e) {
                          return Obx(() {
                            return IncomeListPage(
                              key: PageStorageKey(
                                  "Page_income_list_${index + 1}"),
                              dataType: index + 1,
                              dateTime: controller.dateTime.value,
                            );
                          });
                        }).toList(),
                      ))
                    ],
                  ));
            }));
  }

  Widget _buildTabBar(MyIncomePageController controller) {
    return TabBar(
      padding: EdgeInsets.fromLTRB(4.w, 0, 4.w, 10.w),
      controller: controller.tabController,
      tabs: controller.tabs,
      isScrollable: true,
      indicatorSize: TabBarIndicatorSize.label,
      tabAlignment: TabAlignment.start,
      dividerColor: COLOR.transparent,
      overlayColor: WidgetStateProperty.all(COLOR.transparent),
      labelStyle: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600),
      unselectedLabelStyle: TextStyle(fontSize: 17.sp),
      labelColor: COLOR.color_333333,
      unselectedLabelColor: COLOR.color_666666,
      labelPadding: EdgeInsets.symmetric(horizontal: 12.w),
      indicatorPadding: EdgeInsets.zero,
      indicatorColor: Colors.transparent,
      // indicator: const TabDotIndicator(
      //     borderSide: BorderSide(color: Color(0xffc74e42), width: 10),
      //     indicatorWidth: 0,
      //     indicatorBottom: 20),
    );
  }
}
