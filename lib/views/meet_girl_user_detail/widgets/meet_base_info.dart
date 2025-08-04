import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class MeetBaseInfoWidget extends GetView<MeetGirlUserDetailController> {
  MeetBaseInfoWidget({super.key, required this.meetUserId})
      : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  static final TextStyle _baseInfoTextStyle = TextStyle(
    fontSize: 13.w,
    color: const Color(0xff333333),
  );

  List<Widget> _buildTypeIs2() {
    return [
      Obx(() => Text.rich(TextSpan(children: [
            const TextSpan(text: '个人信息: '),
            TextSpan(
                text: "${controller.meetUserDetail.value.age?.toString()}岁"),
            TextSpan(
                text:
                    "${controller.meetUserDetail.value.heightNum?.toString()}CM"),
            TextSpan(text: "${controller.meetUserDetail.value.bust}杯罩"),
          ], style: _baseInfoTextStyle))),
      Obx(() => Text.rich(TextSpan(children: [
            const TextSpan(text: '附加项目: '),
            TextSpan(
                text: controller.meetUserDetail.value.extraItemPrice?.keys
                        .join(',') ??
                    ''),
          ], style: _baseInfoTextStyle))),
      Obx(() => Text.rich(TextSpan(children: [
            const TextSpan(text: '是否露脸: '),
            TextSpan(
                text: controller.meetUserDetail.value.showFace == true
                    ? '是'
                    : '否'),
          ], style: _baseInfoTextStyle))),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 16.w, horizontal: 14.w),
            decoration: BoxDecoration(
              color: const Color(0xff999999).withValues(alpha: 0.1),
              borderRadius: BorderRadius.all(Radius.circular(8.w)),
            ),
            child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10.w,
                  children: controller.isLuoLiao
                      ? _buildTypeIs2()
                      : [
                          Obx(() => controller.meetUserDetail.value.releaseUser
                                      ?.indemnity ==
                                  true
                              ? Text.rich(TextSpan(children: [
                                  const TextSpan(text: '个人信息: '),
                                  TextSpan(
                                      text:
                                          "${controller.meetUserDetail.value.age?.toString()}岁"),
                                  TextSpan(
                                      text:
                                          "${controller.meetUserDetail.value.heightNum?.toString()}CM"),
                                  TextSpan(
                                      text:
                                          "${controller.meetUserDetail.value.bust}杯罩"),
                                ], style: _baseInfoTextStyle))
                              : const SizedBox.shrink()),
                          Obx(() => Text.rich(TextSpan(children: [
                                const TextSpan(text: '所在地区: '),
                                TextSpan(
                                    text: controller.meetUserDetail.value
                                            .provinceName ??
                                        ''),
                                TextSpan(
                                    text: controller
                                            .meetUserDetail.value.cityName ??
                                        ''),
                              ], style: _baseInfoTextStyle))),
                          // 消费情况
                          Obx(() => Text.rich(TextSpan(children: [
                                const TextSpan(text: '消费情况: '),
                                TextSpan(
                                    text:
                                        "${controller.meetUserDetail.value.price}/P, 包夜价格: ${controller.meetUserDetail.value.nightPrice ?? '-'}"),
                              ], style: _baseInfoTextStyle))),
                          // 服务项目
                          Obx(() => Text.rich(TextSpan(children: [
                                const TextSpan(text: '服务项目: '),
                                ...(controller
                                            .meetUserDetail.value.serviceTags ??
                                        [])
                                    .map((e) => TextSpan(text: "$e, ")),
                              ], style: _baseInfoTextStyle))),
                          // 服务时间
                          Obx(() => Text.rich(TextSpan(children: [
                                const TextSpan(text: '服务时间: '),
                                TextSpan(
                                    text: controller
                                            .meetUserDetail.value.serviceTime ??
                                        ''),
                              ], style: _baseInfoTextStyle))),
                          // 服务详情
                          Obx(() => Text.rich(TextSpan(children: [
                                const TextSpan(text: '服务详情: '),
                                TextSpan(
                                    text:
                                        controller.meetUserDetail.value.info ??
                                            ''),
                              ], style: _baseInfoTextStyle))),
                        ],
                )),
          )
        ],
      ),
    );
  }
}
