/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-03-11 10:55:16
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /pinchage_app/lib/views/player/views/stop_ad.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/assets/styles.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import '../controllers/video_play_controller.dart';

class VipPermissionView extends StatelessWidget {
  final VideoPlayController vc;
  const VipPermissionView({super.key, required this.vc});

  @override
  Widget build(BuildContext context) {
    if (!vc.showVipPermission) return const SizedBox.shrink();

    return Positioned.fill(
      child: Container(
        color: Colors.black.withValues(alpha: 0.8),
        child: Column(
          children: [
            15.verticalSpace,
            Row(
              children: [
                Icon(Icons.arrow_back, color: Colors.white, size: 20.w)
                    .onTap(() => Get.back()),
              ],
            ).paddingLeft(10.w),
            15.verticalSpace,
            TextView(
                text: "试看结束",
                fontSize: 16.w,
                color: Colors.white,
                fontWeight: FontWeight.bold),
            5.verticalSpace,
            TextView(
                text: "开通VIP观看完整版",
                fontSize: 15.w,
                color: Colors.white,
                fontWeight: FontWeight.bold),
            15.verticalSpace,
            SizedBox(
              width: 235.w,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  EasyButton(
                    "开通VIP",
                    textStyle: kTextStyle(Colors.black,
                        fontsize: 14.w, weight: FontWeight.bold),
                    width: 110.w,
                    height: 35.w,
                    borderRadius: BorderRadius.circular(17.5.w),
                    backgroundColor: COLOR.color_08b4fd,
                    onTap: () => Get.toVip(),
                  ),
                  EasyButton(
                    "做任务得VIP",
                    textStyle: kTextStyle(Colors.black,
                        fontsize: 14.w, weight: FontWeight.bold),
                    width: 110.w,
                    height: 35.w,
                    borderRadius: BorderRadius.circular(17.5.w),
                    backgroundColor: COLOR.color_08b4fd,
                    // onTap: () => Get.toNamed(Routes.mineLottery),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
