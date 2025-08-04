import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/ad_banner/ad_banner.dart';
import 'package:pinchage_app/components/base_page/base_loading_widget.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/tab_bar/taste_tea_tab_bar.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import 'pin_cha_controller.dart';

class PinChaPage extends StatelessWidget {
  PinChaPage({super.key});

  final PinChaController controller = Get.put(PinChaController());

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxScrolled) {
        return [
          SliverToBoxAdapter(
              child: const AdBanner(adress: AdPlaceNameEnum.BT_BANNER)
                  .marginOnly(top: 11.w, left: 16.w, right: 16.w)),
          SliverToBoxAdapter(
            child: Container(
              height: 80.w,
              margin: EdgeInsets.only(top: 16.w, bottom: 10.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ImageView(
                          src: AppImagePath.discovery_function_5,
                          width: 80.w,
                          height: 80.w,
                          fit: BoxFit.cover)
                      .onOpaqueTap(() => controller.onClick('探花实录')),
                  ImageView(
                          src: AppImagePath.discovery_function_6,
                          width: 80.w,
                          height: 80.w,
                          fit: BoxFit.cover)
                      .onOpaqueTap(() => controller.onClick('茶坊裸聊')),
                  ImageView(
                          src: AppImagePath.discovery_function_7,
                          width: 80.w,
                          height: 80.w,
                          fit: BoxFit.cover)
                      .onOpaqueTap(() => controller.onClick('签到福利')),
                  ImageView(
                          src: AppImagePath.discovery_function_8,
                          width: 80.w,
                          height: 80.w,
                          fit: BoxFit.cover)
                      .onOpaqueTap(() => controller.onClick('AI制作')),
                ],
              ),
            ).marginHorizontal(16.w),
          ),
        ];
      },
      body: Obx(() {
        return controller.isShow.value 
            ? Column(
                children: [
                  TasteTeaTabBar(
                    imagePath: AppImagePath.tabbar_common_indicator,
                    tabStrings: controller.tabList,
                    controller: controller.tabController,
                    imageWidth: 26.w,
                    imageHeight: 26.w,
                    tabBarHeight: 40.w,
                    labelStyle: TextStyle(
                        fontSize: 18.w,
                        fontWeight: FontWeight.bold,
                        color: COLOR.color_333333),
                    unselectedLabelStyle: TextStyle(
                        fontSize: 16.w,
                        fontWeight: FontWeight.normal,
                        color: COLOR.color_333333),
                  ).marginOnly(left: 16.w, right: 16.w, top: 5.w),
                  Expanded(
                    child: TabBarView(
                      controller: controller.tabController,
                      children: controller.tabViewList,
                    ),
                  ),
                ],
              )
            : const BaseLoadingWidget();
      }),
    );
  }
}
