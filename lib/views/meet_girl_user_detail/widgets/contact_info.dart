import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class ContactInfoWidget extends GetView<MeetGirlUserDetailController> {
  ContactInfoWidget({super.key, required this.meetUserId})
      : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 14.w),
      decoration: BoxDecoration(
        color: const Color(0xfff6f2ef),
        borderRadius: BorderRadius.all(Radius.circular(8.w)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "联系方式: ",
            style: TextStyle(fontSize: 13.w, color: const Color(0xff333333)),
          ),
          Obx(() => Text(
                controller.meetUserDetail.value.unlock == true
                    ? controller.meetUserDetail.value.contactDtl ?? ''
                    : controller.isLuoLiao
                        ? '****** 已隐藏,需预约解锁'
                        : '****** 已隐藏,需${controller.meetUserDetail.value.unlockGold ?? ''}金币解锁',
                style: TextStyle(
                    fontSize: 13.w,
                    color: const Color(0xffc74e42),
                    fontWeight: FontWeight.w500),
              )),
        ],
      ),
    );
  }
}
