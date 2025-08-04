import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/ad_banner/ad_banner.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/tab_bar_indicator/tab_dot_indicator.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/enum.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../utils/color.dart';
import 'tea_naked_chat_item_page.dart';
import 'tea_naked_chat_page_controller.dart';

class TeaNakedChatPage extends StatefulWidget {
  const TeaNakedChatPage({super.key});

  @override
  State<TeaNakedChatPage> createState() => _TeaNakedChatPageState();
}

class _TeaNakedChatPageState extends State<TeaNakedChatPage> {
  final controller = Get.put(TeaNakedChatPageController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  _buildAppBar() {
    return AppBarView(
      isShowBottomLine: true,
      titleText: '茶坊裸聊',
      actions: [
        TextView(
          text: "裸聊入驻",
          color: COLOR.color_CF5140,
          fontSize: 14.w,
          fontWeight: FontWeight.w600,
        ).marginOnly(right: 18.w).onOpaqueTap(() {
          Get.toNamed(Routes.joinChat);
        })
      ],
    );
  }

  Widget _buildBody() {
    return GetBuilder<TeaNakedChatPageController>(
        assignId: true,
        builder: (_) {
          return NestedScrollView(
            headerSliverBuilder: (context, innerBoxScrolled) {
              return [
                SliverToBoxAdapter(
                    child: const AdBanner(adress: AdPlaceNameEnum.BT_BANNER)
                        .marginOnly(top: 11.w, left: 16.w, right: 16.w)),
              ];
            },
            body: controller.tabController == null
                ? const SizedBox.shrink()
                : Column(
                    children: [
                      _buildTabBar(),
                      Expanded(
                        child: _buildTabView(),
                      ),
                    ],
                  ),
          );
        });
  }

  Widget _buildTabBar() {
    return SizedBox(
      height: 36.w,
      child: TabBar(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        controller: controller.tabController,
        tabs: controller.tabItems
            .map((e) => Tab(
                  text: e,
                ))
            .toList(),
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
            indicatorBottom: 25),
      ),
    );
  }

  _buildTabView() {
    return TabBarView(
      controller: controller.tabController,
      children: controller.tabItems.mapIndexed((index, v) {
        return TeaNakedChatItemPage(
          classifyId: index.toString(),
          classifyTitle: v,
        );
      }).toList(),
    );
  }
}
