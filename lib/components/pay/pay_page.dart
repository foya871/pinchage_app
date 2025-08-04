import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../services/user_service.dart';
import '../../utils/ad_jump.dart';
import '../app_bg_view.dart';
import '../rich_text_view.dart';
import '../text_view.dart';
import 'model/recharge_type_model.dart';
import 'pay_enum.dart';
import 'pay_utils.dart';
import 'pay_view.dart';

class PayPage extends StatefulWidget {
  final double amount; //支付金额
  final int payId; //购买的ID
  //购买类型 (1-常规充值; 2-购买VIP; 3-购买金币; 4-购买门票; 5-购买AI_VIP会员)
  final PurTypeEnum purType; //购买类型
  final List<RechargeTypeModel> payType; //支付类型
  final bool isShowBalance; //是否显示余额
  final bool isAddBalancePay; //是否添加余额支付
  final bool isDefaultSelectedFirst; //是否默认选中第一个
  final bool isShowNotPayType; //是否显示没有支付方式
  final Function(PayTypeEnum purType)? onPaySelected; //选择的支付类型回调
  final Function()? onPaySuccess; //成功后才回调
  const PayPage({
    super.key,
    required this.amount,
    required this.payId,
    required this.purType,
    required this.payType,
    this.isShowBalance = true,
    this.isAddBalancePay = true,
    this.isDefaultSelectedFirst = true,
    this.isShowNotPayType = true,
    this.onPaySelected,
    this.onPaySuccess,
  });

  @override
  State<PayPage> createState() => _PayPageState();
}

class _PayPageState extends State<PayPage> {
  final userService = Get.find<UserService>();
  var currentPayType = PayTypeEnum.unKnown;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        20.verticalSpace,
        //标题
        _buildTitleView(),
        10.verticalSpace,
        _buildPayAmountView(),
        20.verticalSpace,
        //支付选项
        _buildPayOptionsView(),
        20.verticalSpace,
        //支付说明
        _buildPayTipView(),
        30.verticalSpace,
        //支付按钮
        _buildBottomView(),
      ],
    ).marginHorizontal(20.w);
  }

  ///标题
  _buildTitleView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.close, color: COLOR.transparent, size: 30.w),
        const Spacer(),
        TextView(
          text: "选择支付方式",
          fontSize: 15.w,
          color: COLOR.color_333333,
        ),
        const Spacer(),
        ImageView(
          src: AppImagePath.community_icon_dialog_close,
          width: 30.w,
          height: 30.w,
        ).onOpaqueTap(() => Get.back()),
      ],
    );
  }

  _buildPayAmountView() {
    return RichTextView(
      text: "支付金额：${widget.amount}元",
      specifyTexts: ["${widget.amount}元"],
      style: TextStyle(fontSize: 14.w, color: COLOR.color_333333),
      highlightStyle:
          TextStyle(fontSize: 14.w, color: COLOR.themeSelectedColor),
    );
  }

  ///支付选项
  _buildPayOptionsView() {
    return PayView(
      payType: widget.payType,
      isShowBalance: widget.isShowBalance,
      isAddBalancePay: widget.isAddBalancePay,
      isDefaultSelectedFirst: widget.isDefaultSelectedFirst,
      isShowNotPayType: widget.isShowNotPayType,
      balance: userService.assets.bala ?? 0,
      onPaySelected: (payType) {
        currentPayType = payType;
        widget.onPaySelected?.call(payType);
      },
    );
  }

  ///支付说明
  _buildPayTipView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: "支付提示：",
          fontSize: 13.w,
          color: COLOR.color_666666,
        ),
        10.verticalSpace,
        TextView(
          text: "1.跳转后请及时付款，超时支付无法到账，需要重新发起\n"
              "2.每天发起支付不可超过5次，连续发起且未支付，当千账号将回加入黑名单\n"
              "3.支付通道在夜间比较忙碌，为保证您的体验，尽量选择白天支付",
          fontSize: 12.w,
          color: COLOR.color_666666,
        ),
      ],
    );
  }

  _buildBottomView() {
    return Column(
      children: [
        AppBgView(
          backgroundColor: COLOR.themeSelectedColor,
          height: 40.w,
          radius: 20.w,
          text: "立即付款",
          textColor: COLOR.white,
          textSize: 15.w,
          fontWeight: FontWeight.w500,
          onTap: () {
            PayUtils.startPay(
              amount: widget.amount,
              payId: widget.payId,
              purType: widget.purType,
              payType: currentPayType,
              balance: userService.assets.bala ?? 0,
              onSuccess: () {
                userService.updateAll();
                widget.onPaySuccess?.call();
                Get.back();
              },
            );
          },
        ),
        15.verticalSpace,
        RichTextView(
          text: "支付问题反馈，点击在线客服",
          specifyTexts: const ["在线客服"],
          style: TextStyle(fontSize: 12.w, color: COLOR.color_666666),
          highlightStyle:
              TextStyle(fontSize: 12.w, color: COLOR.themeSelectedColor),
          onTap: (value) => kOnLineService(),
        ),
        30.verticalSpace,
      ],
    ).marginHorizontal(15.w);
  }
}
