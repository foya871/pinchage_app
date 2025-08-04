import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../components/no_more/no_data_list_view.dart';
import '../../../../components/tab_bar_indicator/tab_dot_indicator.dart';
import '../../../../utils/color.dart';
import 'history_list_page.dart';
import 'history_record_controller.dart';

class HistoryRecordPage extends StatelessWidget {
  HistoryRecordPage({super.key});

  final HistoryRecordController controller = Get.put(HistoryRecordController());

  Widget _buildTabBar(HistoryRecordController controller) {
    return TabBar(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      controller: controller.tabController,
      tabs: controller.tabs,
      indicatorSize: TabBarIndicatorSize.label,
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
          indicatorBottom: 25),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('往期记录'),
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(1.w),
            child: Container(
              height: 1.w,
              color: COLOR.color_F0F0F0,
            ),
          )),
      body: GetBuilder<HistoryRecordController>(builder: (controller) {
        return Container(
          padding: EdgeInsets.only(left: 20.w, right: 20.w),
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 36.w,
                margin: EdgeInsets.only(top: 5.w, bottom: 5.w),
                child: _buildTabBar(controller),
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                TextView(
                  text: '期数',
                  color: COLOR.color_666666,
                  fontSize: 15.w,
                  textAlign: TextAlign.left,
                ),
                TextView(
                  text: '开奖时间',
                  color: COLOR.color_666666,
                  fontSize: 15.w,
                ).marginLeft(61.w),
                TextView(
                  text: '中奖用户',
                  color: COLOR.color_666666,
                  fontSize: 15.w,
                ).marginLeft(36.w),
                TextView(
                  text: '我的投入',
                  color: COLOR.color_666666,
                  fontSize: 15.w,
                  textAlign: TextAlign.right,
                ).marginLeft(38.w),
              ]).marginBottom(10.w),
              Expanded(
                child: TabBarView(
                  controller: controller.tabController,
                  children: const [
                    HistoryBetListPage(numberType: 1),
                    HistoryBetListPage(numberType: 2),
                    HistoryBetListPage(numberType: 3),
                  ],
                ),
              )
            ],
          ),
        );
      }),
    );
  }
}
