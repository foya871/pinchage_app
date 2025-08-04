import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/promotion/invited_records/invited_records_controller.dart';

class InvitedRecordsPage extends GetView<InvitedRecordsController> {
  const InvitedRecordsPage({super.key});

  Widget _buildInvitedNumItem(
    String title,
    String value,
    Color? backgroundColor,
    BorderRadius? borderRadius,
    Border? border,
  ) {
    return AppBgView(
      height: 60.w,
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      border: border,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextView(
            text: title,
            color: COLOR.color_666666,
            fontSize: 12.w,
          ),
          TextView(
            text: value,
            color: COLOR.color_333333,
            fontSize: 18.w,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

  Widget _buildInvitedNum() {
    return AppBgView(
      backgroundColor: Colors.white,
      border: Border.all(color: COLOR.color_F3EEEA, width: 1.w),
      borderRadius: BorderRadius.circular(10.w),
      child: Column(
        children: [
          9.w.verticalSpaceFromWidth,
          TextView(
            text: "总共邀请注册人数",
            color: COLOR.color_666666,
            fontSize: 12.w,
          ),
          TextView(
            text: "${controller.stat.value?.inviteUserNum ?? 0}",
            color: COLOR.color_333333,
            fontSize: 18.w,
            fontWeight: FontWeight.w500,
          ),
          12.w.verticalSpaceFromWidth,
          Row(
            spacing: 4.w,
            children: [
              Expanded(
                child: _buildInvitedNumItem(
                  "一级有效邀请人数",
                  "${controller.stat.value?.inviteOneNum ?? 0}",
                  COLOR.color_F6F2EF,
                  BorderRadius.only(
                    bottomLeft: Radius.circular(9.w),
                  ),
                  null,
                ),
              ),
              Expanded(
                child: _buildInvitedNumItem(
                  "二级有效邀请人数",
                  "${controller.stat.value?.inviteTwoNum ?? 0}",
                  COLOR.color_F6F2EF,
                  null,
                  null,
                ),
              ),
              Expanded(
                child: _buildInvitedNumItem(
                  "三级有效邀请人数",
                  "${controller.stat.value?.inviteThreeNum ?? 0}",
                  COLOR.color_F6F2EF,
                  BorderRadius.only(
                    bottomRight: Radius.circular(9.w),
                  ),
                  null,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTotalNum() {
    return Row(
      spacing: 7.w,
      children: [
        Expanded(
          child: _buildInvitedNumItem(
            "总共获得积分",
            "${controller.stat.value?.remainingIntegral ?? 0}",
            null,
            BorderRadius.circular(10.w),
            Border.all(color: COLOR.color_F3EEEA, width: 1.w),
          ),
        ),
        Expanded(
          child: _buildInvitedNumItem(
            "总共充值人数",
            "${controller.stat.value?.inviteUserPayNum ?? 0}",
            null,
            BorderRadius.circular(10.w),
            Border.all(color: COLOR.color_F3EEEA, width: 1.w),
          ),
        ),
        Expanded(
          child: _buildInvitedNumItem(
            "总共邀请用户佣金",
            "${controller.stat.value?.brokerage ?? 0}",
            null,
            BorderRadius.circular(10.w),
            Border.all(color: COLOR.color_F3EEEA, width: 1.w),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "邀请记录"),
        bottom: PreferredSize(
          preferredSize: Size.zero,
          child: Divider(
            color: Colors.black.withValues(alpha: 0.15),
            height: 0.5.w,
          ),
        ),
      ),
      body: Column(
        children: [
          10.w.verticalSpaceFromWidth,
          _buildInvitedNum(),
          9.w.verticalSpaceFromWidth,
          _buildTotalNum(),
          10.w.verticalSpaceFromWidth,
          ImageView(
            src: AppImagePath.promotion_dash,
            height: 1.w,
          ),
        ],
      ).paddingHorizontal(16.w),
    );
  }
}
