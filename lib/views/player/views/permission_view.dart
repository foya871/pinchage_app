/*
 * @Author: wangdazhuang
 * @Date: 2024-12-03 09:12:34
 * @LastEditTime: 2025-03-11 10:55:16
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /pinchage_app/lib/views/player/views/stop_ad.dart
 */

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/enum.dart';
import 'package:pinchage_app/utils/extension.dart';
import '../controllers/video_play_controller.dart';

class PermissionView extends StatelessWidget {
  final VideoPlayController vc;
  const PermissionView({super.key, required this.vc});

  @override
  Widget build(BuildContext context) {
    final video = vc.video.value;
    if (video.canWatch == true) return const SizedBox.shrink();
    final type = video.reasonType;
    final ispay = type == VideoReasonTypeValueEnum.NeedPay;
    final txt = ispay ? '${video.price ?? 0}金币观看完整版' : '开通VIP观看完整版';
    return Positioned(
      right: 0,
      bottom: 40.w,
      child: Container(
        height: 30.w,
        width: 160.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
            color: const Color(0xffffc59c).withValues(alpha: 0.6),
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15.w),
                bottomLeft: Radius.circular(15.w))),
        child: TextView(
          text: txt,
          color: Colors.white,
          fontSize: 14.w,
          fontWeight: FontWeight.bold,
        ),
      ).onTap(() {
        if (ispay) {
          vc.showBuyPermissionBox();
          return;
        }
        Get.toVip();
      }),
    );
  }
}
