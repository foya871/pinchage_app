import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/discovery/private_custom_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

class MyAppointmentCustomItemView extends StatelessWidget {
  const MyAppointmentCustomItemView({
    super.key,
    this.model,
    required this.isBroker,
    this.chatAction,
    this.cancelAction,
    this.doneAction,
  });

  final PrivateCustomModel? model;
  final bool isBroker;
  final Function()? chatAction;
  final Future<void> Function()? cancelAction;
  final Future<void> Function()? doneAction;

  _buildTitle() {
    return TextView(
      text: "${model?.province ?? ''}>${model?.city ?? ''}",
      color: COLOR.color_333333,
      fontSize: 14.w,
      fontWeight: FontWeight.w500,
    );
  }

  _buildSubtitle() {
    return TextView(
      text: model?.title ?? "",
      color: COLOR.color_666666,
      fontSize: 13.w,
      fontWeight: FontWeight.w500,
    );
  }

  _buildType() {
    // 定制类型:1-楼凤 2-外围 3-兼职 4-包养 5-会所 6-男同
    final types = ["楼凤", "外围", "兼职", "包养", "会所", "男同"];

    final type = types[max(model?.privateType ?? 0, 0)];
    return TextView(
      text: "类型：$type",
      color: COLOR.color_666666,
      fontSize: 12.w,
    );
  }

  _buildAddress() {
    return TextView(
      text: "地址：${model?.address ?? ""}",
      color: COLOR.color_666666,
      fontSize: 12.w,
    );
  }

  _buildPrice() {
    return Row(
      children: [
        TextView(
          text: "价格：",
          color: COLOR.color_666666,
          fontSize: 12.w,
        ),
        TextView(
          text: model?.consumption ?? "",
          color: COLOR.color_E0A75D,
          fontSize: 12.w,
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }

  _buildDesc() {
    return TextView(
      text: "说明：${model?.instructions ?? ''}",
      color: COLOR.color_666666,
      fontSize: 12.w,
    );
  }

  Widget _buildBottom() {
    final statusText = {
      0: "待接单",
      1: "进行中",
      2: "已完成",
      3: "已取消",
    };

    return Obx(() {
      return Row(
        children: [
          Expanded(
            child: AppBgView(
              backgroundColor: COLOR.color_E0A75D,
              height: 36.w,
              borderRadius: BorderRadius.circular(6.w),
              padding: EdgeInsets.only(left: 10.w),
              child: Row(
                spacing: 8.2,
                children: [
                  ImageView(
                    src: model?.logo ?? "",
                    width: 30.w,
                    height: 30.w,
                    borderRadius: BorderRadius.circular(30.w / 2),
                  ),
                  Expanded(
                    child: TextView(
                      text: isBroker
                          ? model?.brokerName ?? ''
                          : "经纪人·${model?.brokerName ?? ''}",
                      color: Colors.white,
                      fontSize: 12.w,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  )
                ],
              ),
            ),
          ),
          14.w.horizontalSpace,
          ImageView(
            src: AppImagePath.mine_mine_appointment_message,
            width: 34.w,
            height: 34.w,
          ).onOpaqueTap(() {
            chatAction?.call();
          }),
          10.w.horizontalSpace,
          if (model?.status?.value == 1)
            Row(
              children: [
                _buildButton("取消", () async {
                  await cancelAction?.call();
                }),
                10.w.horizontalSpace,
                _buildButton("完成", () async {
                  await doneAction?.call();
                }),
              ],
            ),
          if (model?.status?.value != 1)
            _buildButton(
              statusText[model?.status?.value ?? 1] ?? '',
              () async {},
            ),
        ],
      );
    });
  }

  Widget _buildButton(String title, Future<void> Function()? onTap) {
    return EasyButton(
      title,
      backgroundColor: COLOR.color_C74E42,
      height: 30.w,
      width: 72.w,
      borderRadius: BorderRadius.circular(30.w / 2),
      textStyle: TextStyle(
        color: Colors.white,
        fontSize: 14.w,
        fontWeight: FontWeight.w500,
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBgView(
      alignment: Alignment.centerLeft,
      border: Border.all(
        color: COLOR.color_F3EEEA,
        width: 1.w,
      ),
      borderRadius: BorderRadius.circular(12.w),
      padding: EdgeInsets.only(
        top: 20.w,
        left: 10.w,
        right: 7.w,
        bottom: 15.w,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5.w,
        children: [
          _buildTitle(),
          _buildSubtitle(),
          _buildType(),
          _buildAddress(),
          _buildPrice(),
          _buildDesc(),
          _buildBottom(),
        ],
      ),
    );
  }
}
