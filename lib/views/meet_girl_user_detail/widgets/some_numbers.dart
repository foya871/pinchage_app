import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class SomeNumbersWidget extends GetView<MeetGirlUserDetailController> {
  SomeNumbersWidget({
    super.key,
    required this.meetUserId,
  }) : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          AppImagePath.icons_ic_unlock,
          width: 13.w,
        ),
        SizedBox(
          width: 5.8.w,
        ),
        Obx(() => Text(
              "${controller.meetUserDetail.value.lockNum ?? ''}",
              style: TextStyle(fontSize: 12.w, color: const Color(0xff999999)),
            )),
        SizedBox(
          width: 13.w,
        ),
        Image.asset(
          AppImagePath.icons_ic_favorite,
          width: 13.w,
        ),
        SizedBox(
          width: 5.8.w,
        ),
        Obx(() => Text(
              "${controller.meetUserDetail.value.bu ?? ''}",
              style: TextStyle(fontSize: 12.w, color: const Color(0xff999999)),
            )),
        SizedBox(
          width: 13.w,
        ),
        Obx(() => Text(
              "${Utils.dateAgo(controller.meetUserDetail.value.createdAt?.toString() ?? '')}更新",
              style: TextStyle(fontSize: 12.w, color: const Color(0xff999999)),
            )),
      ],
    );
  }
}
