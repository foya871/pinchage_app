import 'package:collection/collection.dart';
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/ad_banner/ad_banner.dart';
import 'package:pinchage_app/components/ad_cells/ad_list_cell.dart';
import 'package:pinchage_app/components/ad_cells/style.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/event_bus/event_bus.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/loading_dialog.dart';
import 'package:pinchage_app/views/discovery/flowers_record/record_of_flowers_page_controller.dart';
import 'package:pinchage_app/views/discovery/flowers_record/video_list_page.dart';

import '../../../assets/styles.dart';
import '../../../components/tab_bar_indicator/tab_dot_indicator.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/enum.dart';

class RecordOfFlowersPage extends StatelessWidget {
  const RecordOfFlowersPage({super.key});

  @override
  Widget build(BuildContext context) {
    // controller.screenWidth.value = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: AppBarView(
          titleText: "探花实录",
        ),
        body: GetBuilder<RecordOfFlowersPageController>(
            init: RecordOfFlowersPageController(),
            builder: (controller) {
              return NestedScrollView(
                  headerSliverBuilder: (context, innerBoxScrolled) {
                    return [
                      Divider(
                        color: COLOR.color_F5F5F5,
                        height: 1.w,
                      ).marginBottom(12.w).sliver,
                      const AdListCell(
                              adPlaceEnum: AdPlaceNameEnum.BT_BANNER,
                              style: AdListCellStyle.square)
                          .marginHorizontal(16.w)
                          .sliver
                    ];
                  },
                  body: controller.classifyTabs.value.isNotEmpty
                      ? Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _buildTabBar(controller),
                                ),
                                _buildTabSort(controller, context)
                              ],
                            ),
                            Expanded(
                                child: TabBarView(
                              controller: controller.tabController,
                              children: controller.classifyTabs
                                  .mapIndexed((index, e) =>
                                      VideoListPage(classifyId: e.classifyId))
                                  .toList(),
                            ))
                          ],
                        )
                      : const Center(
                          child: LoadingDialog(""),
                        ));
            }));
  }

  Widget _buildTabSort(
      RecordOfFlowersPageController controller, BuildContext context) {
    return Container(
      key: controller.key,
      width: 24.w,
      margin:
      EdgeInsets.only(right: 12.w, left: 6.w),
      child: Image.asset(
        AppImagePath.search_ic_filter,
        width: 24.w,
      ).onTap(() {
        final renderBox = controller
            .key.currentContext
            ?.findRenderObject() as RenderBox?;
        final position =
        renderBox?.localToGlobal(Offset.zero);
        showMenu<String>(
            context: context,
            color: Colors.white,
            menuPadding:
            EdgeInsets.symmetric(vertical: 6.w),
            position: RelativeRect.fromLTRB(
                350,
                controller.ads.isNotEmpty
                    ? (position!.dy + 24).w
                    : 130.w,
                12.w,
                0),
            items: <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                  value: "最新",
                  child: Text(
                    "最新",
                    style: TextStyle(
                        fontSize: 13.w,
                        color: controller.sortStr ==
                            "最新"
                            ? COLOR.color_C74E42
                            : COLOR.color_666666),
                  )),
              PopupMenuItem<String>(
                  value: "最热",
                  child: Text(
                    "最热",
                    style: TextStyle(
                        fontSize: 13.w,
                        color: controller.sortStr ==
                            "最热"
                            ? COLOR.color_C74E42
                            : COLOR.color_666666),
                  )),
            ]).then((value) {
          if (value != null) {
            controller.sortStr = value ?? "";
            EventBusInst.fire(VideoFilterEvent(
                controller.sortList
                    .indexOf(value ?? '') +
                    1));
          }
        });
      }),
    );
  }

  Widget _buildTabBar(RecordOfFlowersPageController controller) {
    return SizedBox(
      height: 36.w,
      child: TabBar(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        controller: controller.tabController,
        tabs: controller.classifyTabs
            .map((e) => Tab(
                  text: e.classifyTitle ?? "",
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
}
