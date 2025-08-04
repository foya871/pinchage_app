import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class OrderIndemnityInfosWidget extends GetView<MeetGirlUserDetailController> {
  OrderIndemnityInfosWidget({
    super.key,
    required this.meetUserId,
  }) : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  Widget _buildEmpty() => const SizedBox.shrink();

  Widget _buildOrderInfo() => Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 1.w),
      decoration: BoxDecoration(
        color: const Color(0xffdda152),
        borderRadius: BorderRadius.all(Radius.circular(2.w)),
      ),
      alignment: Alignment.center,
      child: Obx(() => Text(
            "成交${controller.meetUserDetail.value.releaseUser?.fakeOrderNum ?? ''}单",
            style: TextStyle(
              fontSize: 10.w,
              color: Colors.white,
            ),
          )));

  Widget _buildIndemnityInfo() => Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 1.w),
      decoration: BoxDecoration(
        color: const Color(0xffdda152),
        borderRadius: BorderRadius.all(Radius.circular(2.w)),
      ),
      alignment: Alignment.center,
      child: Obx(() => Text(
            "赔偿${controller.meetUserDetail.value.releaseUser?.indemnityPrice ?? ''}",
            style: TextStyle(
              fontSize: 10.w,
              color: Colors.white,
            ),
          )));

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12.w,
      children: [
        Obx(() =>
            (controller.meetUserDetail.value.releaseUser?.fakeOrderNum ?? 0) > 0
                ? _buildOrderInfo()
                : _buildEmpty()),
        Obx(() =>
            (controller.meetUserDetail.value.releaseUser?.indemnity ?? false)
                ? _buildIndemnityInfo()
                : _buildEmpty()),
      ],
    );
  }
}
