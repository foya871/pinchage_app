import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class ReleaseUserInfoWidget extends GetView<MeetGirlUserDetailController> {
  ReleaseUserInfoWidget({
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
      children: [
        Obx(() => ImageView(
              src: controller.meetUserDetail.value.logo ?? '',
              width: 36.w,
              height: 36.w,
              borderRadius: BorderRadius.all(Radius.circular(18.w)),
            )),
        SizedBox(
          width: 8.w,
        ),
        Flexible(
          fit: FlexFit.loose,
          child: Obx(() => Text(
                controller.meetUserDetail.value.releaseUser?.releaseNickName ??
                    '',
                // "123",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.w,
                  color: const Color(0xff608dff),
                  fontWeight: FontWeight.w500,
                ),
              )),
        ),
        SizedBox(
          width: 6.w,
        ),
        Obx(() => Text(
              "发布数·${controller.meetUserDetail.value.releaseUser?.releaseNum ?? ''}",
              style: TextStyle(
                fontSize: 12.w,
                color: const Color(0xff608dff),
                fontWeight: FontWeight.w500,
              ),
            )),
        SizedBox(
          width: 6.w,
        ),
        Obx(() => controller.releaseUserTypeTag.isNotEmpty
            ? Image.asset(
                controller.releaseUserTypeTag,
                height: 16.w,
              )
            : const SizedBox.shrink()),
        Obx(() => controller.isRenderRrivateMessageButton == false
            ? GestureDetector(
                onTap: () {
                  final isVip = Get.find<UserService>().isVIP;
                  if (isVip) {
                    controller.jump2MessagePage();
                  } else {
                    showAlertDialog(
                      Get.context!,
                      title: "提示",
                      message: '开通会员解锁私信功能',
                      leftText: '取消',
                      rightText: "充值会员",
                      onRightButton: () => Get.toVip(),
                    );
                  }
                },
                child: Padding(
                  padding: EdgeInsets.only(left: 6.w),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.w),
                    decoration: BoxDecoration(
                        color: const Color(0xffc74e42),
                        borderRadius: BorderRadius.all(Radius.circular(15.w))),
                    child: Text(
                      "私信",
                      style: TextStyle(fontSize: 12.w, color: Colors.white),
                    ),
                  ),
                ),
              )
            : const SizedBox.shrink())
      ],
    ).onOpaqueTap(() => Get.toBloggerDetail(
        userId:
            controller.meetUserDetail.value.releaseUser?.releaseUserId ?? 0));
  }
}
