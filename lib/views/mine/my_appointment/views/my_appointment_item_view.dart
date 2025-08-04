import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/mine/reservation_record_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/utils.dart';

class MyAppointmentItemView extends StatelessWidget {
  const MyAppointmentItemView({
    super.key,
    this.model,
    this.selectDateAction,
    this.selectServiceAction,
    this.inputMarkAction,
    this.chatAction,
    this.cancelAction,
    this.noShowAction,
    this.doneAction,
    required this.isBroker,
    this.complaintAction,
    this.evaluateAction,
  });

  final ReservationRecordModel? model;
  final bool isBroker;
  final Function? selectDateAction;
  final Function? selectServiceAction;
  final Function? inputMarkAction;
  final Function()? chatAction;
  final Future<void> Function()? cancelAction;
  final Future<void> Function()? noShowAction;
  final Future<void> Function()? doneAction;
  final Function()? complaintAction;
  final Function()? evaluateAction;

  Widget _buildTop() {
    final showEndDate = model?.status?.value == 0 && model?.autoAt != null;

    return Row(
      children: [
        TextView(
          text: isBroker
              ? model?.releaseNickName ?? ''
              : model?.buyerNickName ?? '',
          color: COLOR.color_333333,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        4.w.horizontalSpace,
        ImageView(
          src: AppImagePath.community_arrow_right,
          width: 6.w,
          height: 11.w,
        ),
        const Spacer(),
        if (showEndDate)
          Row(
            children: [
              TextView(
                text: "距自动确认订单还剩",
                color: COLOR.color_666666,
                fontSize: 12.w,
                fontWeight: FontWeight.w500,
              ),
              4.w.horizontalSpace,
              TextView(
                text: Utils.formatTimeDifference(model?.autoAt ?? "") ?? '时间无效',
                color: COLOR.color_c74e42,
                fontSize: 14.w,
              ),
            ],
          )
      ],
    );
  }

  Widget _buildMeetUser() {
    String price = '';
    if (model?.type == 1) {
      if (model?.price != null) {
        price = "$price${model!.price}/P";
      }
      if (model?.nightPrice != null) {
        price = "$price ${model!.nightPrice}/夜";
      }
      if (model?.monthPrice != null) {
        price = "$price ${model!.monthPrice}/月";
      }
    } else if (model?.timePrice != null) {
      price = model!.timePrice!.entries
          .map((entry) => '${entry.value}/${entry.key}分钟')
          .join(' ');
    }

    return AppBgView(
      backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
      height: 142.w,
      width: 344.w,
      borderRadius: BorderRadius.circular(5.w),
      child: Row(
        children: [
          6.w.horizontalSpace,
          ImageView(
            src: model?.meetUserLogo ?? "",
            width: 108.w,
            height: 128.w,
            borderRadius: BorderRadius.circular(6.w),
          ),
          10.w.horizontalSpace,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                7.w.verticalSpaceFromWidth,
                Expanded(
                  child: TextView(
                    text: model?.meetNickName ?? '',
                    color: COLOR.color_333333,
                    fontSize: 16.w,
                    fontWeight: FontWeight.w500,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                6.w.verticalSpaceFromWidth,
                TextView(
                  text: price,
                  color: COLOR.color_666666,
                  fontSize: 13.w,
                ),
                4.w.verticalSpaceFromWidth,
                Expanded(
                  child: TextView(
                    text: "订单号：${model?.tradeNo ?? ""}",
                    color: COLOR.color_666666,
                    fontSize: 13.w,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    TextView(
                      text: "预约金：",
                      color: COLOR.color_666666,
                      fontSize: 13.w,
                    ),
                    TextView(
                      text: "￥${model?.unlockGold ?? 0}",
                      color: COLOR.color_c74e42,
                      fontSize: 20.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
                14.w.verticalSpaceFromWidth,
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildEdits() {
    return Obx(
      () => Column(
        spacing: 16.w,
        children: [
          _buildEditItem(
            "预约时间：",
            "选择服务时间",
            model?.appointmentTime,
          ).onOpaqueTap(() {
            selectDateAction?.call();
          }),
          _buildEditItem(
            "服务项目：",
            "选择服务项目",
            model?.serviceType,
          ).onOpaqueTap(() {
            selectServiceAction?.call();
          }),
          _buildEditItem(
            "备注信息：",
            "填写此订单的详细情况最多40字",
            model?.orderRemarkInfo,
          ).onOpaqueTap(() {
            inputMarkAction?.call();
          }),
        ],
      ),
    );
  }

  Widget _buildEditItem(
    String title,
    String placeholder,
    RxString? value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: title,
                color: COLOR.color_333333,
                fontSize: 14.w,
              ),
              if (value!.value.isEmpty)
                TextView(
                  text: placeholder,
                  color: COLOR.color_999999,
                  fontSize: 14.w,
                ),
              if (value.value.isNotEmpty)
                Expanded(
                  child: TextView(
                    text: value.value,
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                  ),
                ),
            ],
          ),
        ),
        ImageView(
          src: AppImagePath.mine_mine_appointment_input,
          width: 24.w,
          height: 24.w,
        )
      ],
    );
  }

  Widget _buildButtonActionButtons() {
    final List<Widget> brokerOngoingButtons = [
      _buildButton("私聊他", () async {
        await chatAction?.call();
      }),
      _buildButton("取消订单", () async {
        await cancelAction?.call();
      }),
      _buildButton("爽约", () async {
        await noShowAction?.call();
      }),
      _buildButton("完成交易", () async {
        await doneAction?.call();
      }),
    ];

    final statusText = {
      0: "进行中",
      1: "已完成",
      2: "已爽约",
      3: "已取消",
    };

    final List<Widget> brokerDoneButtons = [
      _buildButton("私聊他", () async {
        await chatAction?.call();
      }),
      _buildButton(
        statusText[model?.status?.value ?? 1]!,
        () async {},
      ),
    ];

    final List<Widget> brokerButtons =
        model?.status?.value == 0 ? brokerOngoingButtons : brokerDoneButtons;

    final List<Widget> userButtons = [
      _buildButton("私聊他", () async {
        await chatAction?.call();
      }),
      _buildButton("我要投诉", () async {
        await complaintAction?.call();
      }),
      model?.status?.value == 1
          ? _buildButton("评价", () async {
              await evaluateAction?.call();
            })
          : _buildButton("完成交易", () async {
              await doneAction?.call();
            }),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      spacing: 12.w,
      children: isBroker ? brokerButtons : userButtons,
    );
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
    final showEdit = model?.releaseUserType == 1 && model?.status?.value == 0;
    return AppBgView(
      border: Border.all(
        color: COLOR.color_F3EEEA,
        width: 1.w,
      ),
      borderRadius: BorderRadius.circular(12.w),
      padding: EdgeInsets.only(
        top: 10.w,
        left: 12.w,
        right: 12.w,
        bottom: 15.w,
      ),
      child: Column(
        children: [
          _buildTop(),
          10.w.verticalSpaceFromWidth,
          _buildMeetUser(),
          if (showEdit)
            Column(
              children: [
                16.w.verticalSpaceFromWidth,
                _buildEdits(),
                20.w.verticalSpaceFromWidth,
                Divider(
                  color: COLOR.color_EFEFEF,
                  height: 1.w,
                ),
              ],
            ),
          12.w.verticalSpaceFromWidth,
          Obx(() => _buildButtonActionButtons()),
        ],
      ),
    );
  }
}
