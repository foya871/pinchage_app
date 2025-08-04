import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/popup/bottomsheet/abstract_bottom_sheet.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/promotion/promotion_controller.dart';

class PromotionPublishTypeDialog extends AbstractBottomSheet {
  String avatorImagePath(int type) {
    switch (type) {
      case 1:
        return AppImagePath.promotion_merchant_publish;
      case 2:
        return AppImagePath.promotion_personal_publish;
      case 3:
        return AppImagePath.promotion_city_delegate_publish;
      default:
        return AppImagePath.promotion_personal_publish;
    }
  }

  String title(int type) {
    switch (type) {
      case 1:
        return "商家发布";
      case 2:
        return "个人发布";
      case 3:
        return "城市代理发布";
      default:
        return "个人发布";
    }
  }

  bool certified(int type) {
    final UserService userService = Get.find();
    if (!userService.isVIP) {
      return false;
    }
    if (type == 1 && userService.user.broker == 1) {
      return true;
    }
    if (type == 2 && userService.user.broker == 2) {
      return true;
    }
    if (type == 3 && userService.user.broker == 3) {
      return true;
    }
    return false;
  }

  Widget _buildTypeItem(int type) {
    return Stack(children: [
      AppBgView(
        height: 64.w,
        backgroundColor: COLOR.color_F6F2EF,
        borderRadius: BorderRadius.circular(4.w),
        child: Row(
          children: [
            14.w.horizontalSpace,
            ImageView(
              src: avatorImagePath(type),
              width: 44.w,
              height: 44.w,
              borderRadius: BorderRadius.circular(44.w / 2),
            ),
            8.w.horizontalSpace,
            TextView(
              text: title(type),
              color: COLOR.color_333333,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            )
          ],
        ),
        onTap: () {
          Get.back();
          if (certified(type)) {
            Get.toPublish(type: type);
          } else {
            Get.toCertifition(type: type);
          }
        },
      ),
      if (!certified(type))
        Positioned(
          top: 0,
          right: 0,
          child: ImageView(
            src: AppImagePath.promotion_obtaining_certification,
            width: 34.w,
            height: 17.w,
          ),
        )
    ]);
  }

  Widget _buildShare() {
    final UserService userService = Get.find();
    final PromotionController promotionController = Get.find();

    final text = userService.isVIP
        ? "${promotionController.stat.value?.remainingIntegral ?? 0}积分"
        : "暂无发帖资格";

    return Stack(
      children: [
        AppBgView(
          height: 78.w,
          backgroundColor: COLOR.color_F6F2EF,
          borderRadius: BorderRadius.circular(4.w),
          child: Row(
            children: [
              14.w.horizontalSpace,
              ImageView(
                src: AppImagePath.promotion_share,
                width: 50.w,
                height: 50.w,
                borderRadius: BorderRadius.circular(44.w / 2),
              ),
              8.w.horizontalSpace,
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5.w,
                children: [
                  TextView(
                    text: "茶友分享",
                    color: COLOR.color_333333,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                  EasyRichText(
                    "分享资源赚大钱",
                    defaultStyle: TextStyle(
                      color: COLOR.color_6B6B6B,
                      fontSize: 13.w,
                      fontWeight: FontWeight.w500,
                    ),
                    patternList: [
                      EasyRichTextPattern(
                        targetString: "资源",
                        style: TextStyle(
                          color: COLOR.color_6B6B6B,
                          fontSize: 13.w,
                        ),
                      )
                    ],
                  )
                ],
              ),
              const Spacer(),
              AppBgView(
                width: 98.w,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(4.w),
                  bottomRight: Radius.circular(4.w),
                ),
                backgroundColor: COLOR.color_F7D2CE,
                child: TextView(
                  text: text,
                  color: COLOR.color_CB695F,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w600,
                ),
              )
            ],
          ),
        ).onOpaqueTap(() {
          Get.back();
          if (userService.isVIP) {
            Get.toPublish(type: 0);
          } else {
            Get.toNamed(Routes.promotionShare);
          }
        }),
        if (!userService.isVIP)
          Positioned(
            top: 0,
            right: 0,
            child: ImageView(
              src: AppImagePath.promotion_obtaining_certification,
              width: 34.w,
              height: 17.w,
            ),
          )
      ],
    );
  }

  @override
  Widget build() {
    return IntrinsicHeight(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(17.w),
            topRight: Radius.circular(17.w),
          ),
        ),
        padding: EdgeInsets.only(
          top: 26.w,
          left: 16.w,
          right: 16.w,
          bottom: 22.w,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextView(
                  text: "规则",
                  color: COLOR.color_666666,
                  fontSize: 16.w,
                ).onOpaqueTap(() {
                  Get.toNamed(Routes.promotionRules);
                }),
                TextView(
                  text: "选择发布类型",
                  color: COLOR.color_333333,
                  fontSize: 18.w,
                  fontWeight: FontWeight.w500,
                ),
                ImageView(
                  src: AppImagePath.discovery_signin_close,
                  width: 30.w,
                  height: 30.w,
                ).onOpaqueTap(() {
                  Get.back();
                })
              ],
            ),
            22.w.verticalSpaceFromWidth,
            _buildShare(),
            12.w.verticalSpaceFromWidth,
            Row(
              spacing: 8.w,
              children: [
                Expanded(child: _buildTypeItem(1)),
                Expanded(child: _buildTypeItem(2)),
              ],
            ),
            12.w.verticalSpaceFromWidth,
            _buildTypeItem(3),
            16.w.verticalSpaceFromWidth,
            TextView(
              text:
                  "温馨提示：茶友分享发布者无法发布商家发布和个人发布，商家发布者无法发布个人发布和茶友分享，个人发布无法发布茶友分享和商家发布请谨慎认证您的发布身份",
              color: COLOR.color_666666,
              fontSize: 12.w,
            ),
            22.w.verticalSpaceFromWidth,
          ],
        ),
      ),
    );
  }
}
