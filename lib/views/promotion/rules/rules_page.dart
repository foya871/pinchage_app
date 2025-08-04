import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/promotion/promotion_controller.dart';

class RulesPage extends GetView<PromotionController> {
  const RulesPage({super.key});

  String userType() {
    final UserService userService = Get.find();
    switch (userService.user.broker) {
      case 0:
        return "普通用户";
      case 1:
        return "认证经纪人";
      case 2:
        return "个人认证";
      case 3:
        return "城市代理";
      default:
        return "普通用户";
    }
  }

  Widget _buildUserInfo() {
    final UserService userService = Get.find();
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ImageView(
          src: userService.user.logo ?? "",
          width: 60.w,
          height: 60.w,
          borderRadius: BorderRadius.circular(60.w / 2),
        ),
        10.w.horizontalSpace,
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextView(
              text: userService.user.nickName ?? "",
              color: COLOR.color_333333,
              fontSize: 15.w,
              fontWeight: FontWeight.w500,
            ),
            TextView(
              text: userType(),
              color: COLOR.color_999999,
              fontSize: 12.w,
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildUserData() {
    return AppBgView(
      height: 100.w,
      border: Border.all(
        color: COLOR.color_F3EEEA,
        width: 1.w,
      ),
      borderRadius: BorderRadius.circular(6.w),
      child: Row(
        spacing: 110.w,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextView(
                text: "${controller.stat.value?.remainingIntegral ?? 0}",
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600,
                fontSize: 20.w,
              ),
              TextView(
                text: "我的积分总数",
                color: COLOR.color_666666,
                fontSize: 12.w,
              ),
            ],
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextView(
                text:
                    "${((controller.stat.value?.remainingIntegral ?? 0) / 100).toInt()}",
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600,
                fontSize: 20.w,
              ),
              TextView(
                text: "剩余发帖次数",
                color: COLOR.color_666666,
                fontSize: 12.w,
              ),
            ],
          )
        ],
      ),
    );
  }

  final rules = """
1:成为会员获得初始积分200分,发一次帖积分-100
2:VIP用户解锁你的茶帖或者普通用户使用金币解锁你的帖子，积分+5
3:VIP用户或花费金币解锁者的投诉，经查实有违规行为，发帖者积分-100（仅骗子和无效联系方式的投诉类型才会扣分，如遇恶意投诉者可通过“在线客服”向平台进行申诉处理）
4:VIP用户获花费金币解锁者投诉，经查实有违规行为，发帖者积分-100
5:禁止私下收取用户定金/路费等，收取请与用户沟通协商好
6:用户解锁茶贴，获得50%金币收益，收益暂时冻结，7日内帖子无投诉金币解冻到账
""";

  Widget _buildRules() {
    return AppBgView(
      border: Border.all(
        color: COLOR.color_F3EEEA,
        width: 1.w,
      ),
      padding: EdgeInsets.only(
        top: 13.w,
        left: 11.w,
        right: 11.w,
        bottom: 36.w,
      ),
      borderRadius: BorderRadius.circular(6.w),
      child: TextView(
        text: rules,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 13.w,
          height: 1.76,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "规则"),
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
          14.w.verticalSpaceFromWidth,
          _buildUserInfo(),
          20.w.verticalSpaceFromWidth,
          _buildUserData(),
          20.w.verticalSpaceFromWidth,
          TextView(
            text: "发帖规则",
            color: COLOR.color_333333,
            fontWeight: FontWeight.w500,
            fontSize: 16.w,
          ),
          9.w.verticalSpaceFromWidth,
          _buildRules(),
        ],
      ).paddingHorizontal(16.w),
    );
  }
}
