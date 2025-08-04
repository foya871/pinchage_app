import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../components/image_view.dart';
import '../../../components/tab_bar/taste_tea_tab_bar.dart';
import '../../../generate/app_image_path.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import 'role_center_controller.dart';

class RoleCenterPage extends StatelessWidget {
  const RoleCenterPage({super.key, required this.userId});
  final int userId;

  @override
  Widget build(BuildContext context) {
    final RoleCenterController controller =
        Get.put(RoleCenterController(), tag: userId.toString());

    return Scaffold(
      backgroundColor: COLOR.white,
      extendBodyBehindAppBar: true, // 背景色透明
      appBar: AppBar(
        iconTheme: const IconThemeData(color: COLOR.white),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 210.w,
            width: 400.w,
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 120.w,
                  child: ImageView(
                      src: AppImagePath.player_role_top_bg,
                      width: 400.w,
                      height: 120.w,
                      fit: BoxFit.fill),
                ),
                Positioned(
                  top: 110.w,
                  left: 16.w,
                  right: 16.w,
                  height: 63.w,
                  child: SizedBox(
                    height: 63.w,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Obx(
                          () => Row(children: [
                            Container(
                                    width: 63.w,
                                    height: 63.w,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: COLOR.white,
                                      borderRadius:
                                          BorderRadius.circular(31.5.w),
                                      border: Border.all(
                                        color: COLOR.white,
                                        width: 1.5.w,
                                      ),
                                    ),
                                    child: ImageView(
                                        src: controller.user.value.logo ?? '',
                                        width: 60.w,
                                        height: 60.w,
                                        borderRadius:
                                            BorderRadius.circular(30.w),
                                        fit: BoxFit.cover))
                                .marginRight(10.w),
                            TextView(
                                    text: controller.user.value.nickName ?? '',
                                    fontSize: 16.w,
                                    fontWeight: FontWeight.w500,
                                    overflow: TextOverflow.ellipsis,
                                    color: COLOR.color_333333)
                                .marginRight(10.w),
                            Obx(
                              () => controller.cardType.value.isNotEmpty
                                  ? ImageView(
                                      src: controller.cardType.value,
                                      width: 47.w,
                                      height: 18.w,
                                      fit: BoxFit.contain)
                                  : const SizedBox(),
                            )
                          ]),
                        ),
                        Obx(
                          () => Row(
                            children: [
                              controller.user.value.broker == 1 ||
                                      controller.user.value.broker == 3
                                  ? ImageView(
                                          src: AppImagePath
                                              .mine_mine_appointment_message,
                                          width: 32.w,
                                          height: 32.w,
                                          fit: BoxFit.contain)
                                      .marginRight(10.w)
                                      .onOpaqueTap(() {
                                      controller.toChat();
                                    })
                                  : const SizedBox(),
                              controller.isInit.value
                                  ? Container(
                                      width: 60.w,
                                      height: 32.w,
                                      decoration: BoxDecoration(
                                          color: controller.isAttention.value ==
                                                  true
                                              ? COLOR.color_999999
                                                  .withValues(alpha: 0.1)
                                              : COLOR.color_CF5140,
                                          borderRadius:
                                              BorderRadius.circular(16.w)),
                                      alignment: Alignment.center,
                                      child: Text(
                                        controller.isAttention.value == true
                                            ? '已关注'
                                            : '关注',
                                        style: TextStyle(
                                            color:
                                                controller.isAttention.value ==
                                                        true
                                                    ? COLOR.color_999999
                                                    : COLOR.white,
                                            fontSize: 12.w),
                                      ),
                                    ).onOpaqueTap(() {
                                      controller.attention(
                                          controller.isAttention.value);
                                    })
                                  : const SizedBox(),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 180.w,
                  left: 16.w,
                  right: 16.w,
                  height: 20.w,
                  child: Obx(
                    () {
                      return controller.isInit.value
                          ? Row(
                              children: controller.countList
                                  .map((e) => _buildRoleCount(
                                      e.item1, e.item2.toString()))
                                  .toList(),
                            )
                          : SizedBox(height: 20.w);
                    },
                  ),
                )
              ],
            ),
          ),
          Obx(() => controller.isInit.value
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 30.w,
                      child: TasteTeaTabBar(
                        tabStrings: controller.tabs,
                        imagePath: AppImagePath.tabbar_common_indicator,
                        labelStyle: TextStyle(
                          fontSize: 18.w,
                          color: COLOR.color_333333,
                          fontWeight: FontWeight.bold,
                        ),
                        unselectedLabelStyle: TextStyle(
                          fontSize: 16.w,
                          color: COLOR.color_666666,
                          fontWeight: FontWeight.normal,
                        ),
                        controller: controller.tabController,
                      ),
                    ).marginOnly(left: 6.w, right: 6.w, top: 5.w, bottom: 6.w),
                    if (controller.user.value.broker == 1 ||
                        controller.user.value.broker == 3)
                      Row(
                        children: [
                          ImageView(
                            src: AppImagePath.player_location,
                            width: 12.w,
                            height: 15.w,
                            fit: BoxFit.contain,
                          ).marginRight(2.w),
                          TextView(
                            text: controller.cityName.value,
                            fontSize: 14.w,
                            color: COLOR.color_666666,
                          ).marginRight(16.w)
                        ],
                      ).onOpaqueTap(() async {
                        final result = await Get.toNamed(Routes.selectCity);
                        if (result != null) {
                          controller.onCityChange(result.item1);
                        }
                      })
                  ],
                )
              : const SizedBox()),
          Obx(() => controller.isInit.value
              ? Expanded(
                  child: TabBarView(
                    controller: controller.tabController,
                    children: controller.children,
                  ),
                )
              : const Expanded(
                  child: Center(child: CircularProgressIndicator()))),
        ],
      ),
    );
  }

  Widget _buildRoleCount(String text, String count) {
    return Row(
      children: [
        TextView(text: text, fontSize: 14.w, color: COLOR.color_666666)
            .marginRight(4.w),
        TextView(
                text: count,
                fontSize: 14.w,
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600)
            .marginRight(20.w),
      ],
    );
  }
}
