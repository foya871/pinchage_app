import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class FooterWidget extends GetView<MeetGirlUserDetailController> {
  FooterWidget({super.key, required this.meetUserId})
      : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  static final TextStyle _footerTextStyle = TextStyle(
    fontSize: 15.w,
    color: const Color(0xff666666),
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 29.w,
      children: [
        GestureDetector(
          onTap: controller.complaintAction,
          child: Row(
            spacing: 5.w,
            children: [
              Image.asset(
                AppImagePath.icons_ic_complaint,
                width: 23.w,
              ),
              Text('投诉', style: _footerTextStyle),
            ],
          ),
        ),
        GestureDetector(
          onTap: controller.favoriteAction,
          child: Row(
            spacing: 5.w,
            children: [
              Obx(() => Image.asset(
                    controller.meetUserDetail.value.favorites == true
                        ? AppImagePath.icons_ic_favorite_1
                        : AppImagePath.icons_ic_favorite,
                    width: 23.w,
                  )),
              GestureDetector(
                onTap: () {
                  ///
                },
                child: Obx(() => Text(
                      controller.meetUserDetail.value.favorites == true
                          ? '已收藏'
                          : '收藏',
                      style: _footerTextStyle,
                    )),
              ),
            ],
          ),
        ),
        const Expanded(child: SizedBox()),
        Obx(() => Container(
              width: 140.w,
              height: 44.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xffc74e42)
                    .withValues(alpha: controller.isUnlocked ? 0.5 : 1),
                borderRadius: BorderRadius.all(Radius.circular(28.w)),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.w),
              child: GestureDetector(
                onTap: controller.handleUnlockOrArrangeAction,
                child: Obx(() => Text(
                      controller.unlockButtonText,
                      style: TextStyle(
                        fontSize: 15.w,
                        color: const Color(0xffffffff)
                            .withValues(alpha: controller.isUnlocked ? 0.8 : 1),
                      ),
                    )),
              ),
            ))
      ],
    );
  }
}
