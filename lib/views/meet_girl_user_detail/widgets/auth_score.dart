import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class AuthScoreWidget extends GetView<MeetGirlUserDetailController> {
  AuthScoreWidget({super.key, required this.meetUserId})
      : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.meetUserDetail.value.authScore != null
        ? Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.w),
              color: const Color(0xffc74e42).withValues(alpha: 0.2),
            ),
            child: Row(
              spacing: 20.w,
              children: [
                Container(
                  width: 78.w,
                  padding: EdgeInsets.symmetric(vertical: 10.w),
                  decoration: BoxDecoration(
                    color: const Color(0xffc74e42),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8.w),
                      bottomLeft: Radius.circular(8.w),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 0,
                    children: [
                      Text(
                        '小编打分',
                        style: TextStyle(
                            fontSize: 9.w, color: const Color(0xffffffff)),
                      ),
                      Obx(() => Text(
                            '${controller.meetUserDetail.value.authScore}',
                            style: TextStyle(
                                fontSize: 24.w,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xffffda80)),
                          )),
                      Text(
                        '女郎颜值',
                        style: TextStyle(
                            fontSize: 9.w, color: const Color(0xffffffff)),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    alignment: Alignment.centerLeft,
                    child: Obx(() => Text(
                          '地址: ${controller.meetUserDetail.value.provinceName} ${controller.meetUserDetail.value.cityName} ${controller.meetUserDetail.value.address}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 12.w, color: const Color(0xffc74e42)),
                        )),
                  ),
                )
              ],
            ),
          )
        : const SizedBox.shrink());
  }
}
