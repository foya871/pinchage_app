import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/promotion/withdrawal/withdrawal_controller.dart';

class WithdrawalPage extends GetView<WithdrawalController> {
  const WithdrawalPage({super.key});

  Widget _buildTypeTabbar() {
    return TabBar(
      controller: controller.typeController,
      tabs: controller.types.map((e) => Tab(text: e)).toList(),
      labelStyle: TextStyle(
          color: COLOR.color_333333,
          fontSize: 16.w,
          fontWeight: FontWeight.w500),
      unselectedLabelStyle: TextStyle(
        color: COLOR.color_666666,
        fontSize: 16.w,
      ),
      indicatorColor: Colors.transparent,
      dividerColor: Colors.transparent,
      isScrollable: true,
      tabAlignment: TabAlignment.center,
      labelPadding: EdgeInsets.symmetric(horizontal: 22.w),
      onTap: (value) {},
    );
  }

  Widget _buildAmountInput() {
    final UserService userService = Get.find();
    final banlance = userService.assets.bala ?? 0;
    return Column(
      children: [
        Stack(
          children: [
            Row(
              children: [
                Obx(
                  () => controller.type.value == 0
                      ? TextView(
                          text: "￥",
                          color: COLOR.color_333333,
                          fontSize: 18.w,
                          fontWeight: FontWeight.w500,
                        )
                      : ImageView(
                          src: AppImagePath.promotion_gold,
                          width: 20.w,
                          height: 20.w,
                        ),
                ),
                6.w.horizontalSpace,
                Expanded(
                  child: TextField(
                    controller: controller.amountEditingController..text = "0",
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                    ),
                    style: TextStyle(
                      color: COLOR.color_333333,
                      fontSize: 24.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                EasyButton(
                  "全部提现",
                  textStyle: TextStyle(
                    color: COLOR.color_C74E42,
                    fontSize: 14.w,
                  ),
                )
              ],
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Divider(
                color: Colors.black.withValues(alpha: 0.08),
                height: 1.w,
              ),
            )
          ],
        ),
        10.w.verticalSpaceFromWidth,
        Row(
          children: [
            TextView(
              text: "余额：",
              color: COLOR.color_666666,
              fontSize: 12.w,
            ),
            TextView(
              text: "$banlance",
              color: COLOR.color_C74E42,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            const Spacer(),
            TextView(
              text: "满100可提现，最高额度10000",
              color: COLOR.color_999999,
              fontSize: 12.w,
            ),
          ],
        )
      ],
    );
  }

  Widget _buildDestinationTabbar() {
    return TabBar(
      controller: controller.destinationController,
      tabs: controller.destinations.map((e) => Tab(text: e)).toList(),
      labelStyle: TextStyle(
          color: COLOR.color_333333,
          fontSize: 16.w,
          fontWeight: FontWeight.w500),
      unselectedLabelStyle: TextStyle(
        color: COLOR.color_666666,
        fontSize: 16.w,
      ),
      indicator: EasyFixedIndicator(
        color: COLOR.color_C74E42,
        width: 50.w,
        height: 3.w,
        borderRadius: BorderRadius.circular(3.w / 2),
      ),
      dividerColor: Colors.transparent,
      isScrollable: true,
      tabAlignment: TabAlignment.center,
      labelPadding: EdgeInsets.symmetric(horizontal: 30.w),
      onTap: (value) {},
    );
  }

  Widget _buildDestinationInputItem(
    String title,
    TextEditingController controller,
    String placeholder,
  ) {
    return Stack(
      children: [
        Row(
          children: [
            TextView(
              text: title,
              color: COLOR.color_333333,
              fontSize: 18.w,
              fontWeight: FontWeight.w500,
            ),
            Expanded(
              child: TextField(
                controller: controller,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: placeholder,
                  hintStyle: TextStyle(
                    color: COLOR.color_999999,
                    fontSize: 16.w,
                  ),
                ),
                textAlign: TextAlign.end,
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 16.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Divider(
            color: Colors.black.withValues(alpha: 0.08),
            height: 1.w,
          ),
        )
      ],
    );
  }

  Widget _buildDestinationInput() {
    return Column(
      spacing: 10.w,
      children: [
        _buildDestinationInputItem(
          "姓名",
          controller.nameEditingController,
          "输入姓名",
        ),
        Obx(
          () => _buildDestinationInputItem(
            controller.destination.value == 0 ? "支付宝账号" : "银行卡账户",
            controller.numEditingController,
            controller.destination.value == 0 ? "输入支付宝账号" : "输入银行卡账户",
          ),
        ),
      ],
    );
  }

  Widget _buildTip() {
    const tip = """
温馨提示：
1.请填写正确的支付宝账号及姓名，如资料错误可能导致提现失败.
2.提现到账时间为1-2个工作日，请留意银行卡账单状体.
3.你的个人资料将严格保密，不会用于第三方.
""";
    return TextView(
      text: tip,
      color: COLOR.color_999999,
      fontSize: 12.w,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "提现"),
        bottom: PreferredSize(
          preferredSize: Size.zero,
          child: Divider(
            color: Colors.black.withValues(alpha: 0.15),
            height: 0.5.w,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          5.w.verticalSpaceFromWidth,
          _buildTypeTabbar(),
          TextView(
            text: "提现金额",
            color: COLOR.color_666666,
            fontSize: 14.w,
          ),
          5.w.verticalSpaceFromWidth,
          _buildAmountInput(),
          32.w.verticalSpaceFromWidth,
          _buildDestinationTabbar(),
          30.w.verticalSpaceFromWidth,
          _buildDestinationInput(),
          20.w.verticalSpaceFromWidth,
          _buildTip(),
          const Spacer(),
          EasyButton(
            "确认提现",
            width: 368.w,
            height: 44.w,
            borderRadius: BorderRadius.circular(44.w / 2),
            backgroundColor: COLOR.color_C74E42,
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
            onTap: () {
              controller.networkForWithdrawal();
            },
          ),
          29.w.verticalSpaceFromWidth,
        ],
      ).paddingHorizontal(16.w),
    );
  }
}
