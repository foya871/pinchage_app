import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Icons;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../generate/app_image_path.dart' show AppImagePath;
import '../../../../model/community/meet_user_model.dart' show MyUnlockModel;
import '../../../../model/community/my_unlock_model.dart' show MyUnlockModel;
import '../../../../utils/color.dart' show COLOR;
import '../../../../utils/utils.dart' show Utils;

/// share 不显示左上角角标
/// person 左上角显示评分
/// store 左上角显示接单数
enum TeaCellType { share, person, store }

class UnLockFriendsCell extends StatelessWidget {
  UnLockFriendsCell({super.key, required this.model, this.type});

  final MyUnlockModel model;
  TeaCellType? type;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 12.w),
      decoration: BoxDecoration(
        border: Border.all(color: COLOR.hexColor("#F1F1F1"), width: 1.w),
        borderRadius: BorderRadius.circular(12.w),
      ),
      margin: EdgeInsets.only(top: 12.w),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextView(
                  text: "游客${model.releaseNickName ?? ""}",
                  color: COLOR.color_666666,
                  fontSize: 12.w),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12.w,
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.w),
            decoration: BoxDecoration(
              color: Color(0xFFF4F4F4),
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: COLOR.color_F0F0F0,
                      borderRadius: BorderRadius.circular(12.w)),
                  width: 140.w,
                  height: 140.w,
                  child: ImageView(
                    src: model.meetUserLogo ?? "",
                    borderRadius: BorderRadius.circular(70.w),
                    width: 136.w,
                    height: 136.w,
                    defaultPlace: AppImagePath.app_default_placeholder,
                  ),
                ).marginOnly(right: 16.w),
                Expanded(
                    child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextView(
                            text: "${model.meetNickName}",
                            color: COLOR.color_333333,
                            fontSize: 16.w)
                        .marginTop(10.w),
                    TextView(
                            text:
                                "${model.price ?? 0}/P ${model.nightPrice ?? 0}/包夜",
                            color: COLOR.color_666666,
                            fontSize: 12.w)
                        .marginTop(4.w),
                    EasyRichText(
                      "订单号：${model.tradeNo}",
                      defaultStyle: TextStyle(
                        color: COLOR.color_666666,
                        fontSize: 12.w,
                      ),
                      patternList: [
                        EasyRichTextPattern(
                          targetString:
                              "${model.price ?? 0}/P ${model.nightPrice ?? 0}/包夜",
                          style: TextStyle(
                              color: COLOR.color_DDA152,
                              fontWeight: FontWeight.w500,
                              fontSize: 12.w),
                        ),
                      ],
                    ).marginTop(4.w),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextView(
                                text: "解锁金币",
                                color: COLOR.color_666666,
                                fontSize: 12.w)
                            .marginTop(4.w),
                        TextView(
                                text: "${model.unlockGold ?? 0}",
                                color: Color(0xFFc74e42),
                                fontSize: 16.w)
                            .marginLeft(3.w),
                        16.horizontalSpace,
                      ],
                    ).marginTop(5.w)
                  ],
                ).marginRight(10))
              ],
            ),
          ),
          12.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                  width: 72.w,
                  height: 30,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                  decoration: BoxDecoration(
                    color: Color(0xFFc74e42),
                    borderRadius: BorderRadius.circular(12.w),
                  ),
                  child: TextView(
                      text: "我要投诉", color: COLOR.white, fontSize: 12.w)),
              12.horizontalSpace,
              Container(
                  width: 72.w,
                  height: 30,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.w),
                  decoration: BoxDecoration(
                    color: Color(0xFFc74e42),
                    borderRadius: BorderRadius.circular(12.w),
                  ),
                  child:
                      TextView(text: "评价", color: COLOR.white, fontSize: 12.w))
            ],
          )
        ],
      ),
    ).onTap(() {
      /// TODO: 当前的茶贴ID_66042_是固定的,后续要更改
      showToast('当前的茶贴ID_66042_是固定的,后续要更改');
      Get.toMeetGirlUserDetail(meetUserId: model.toUserId ?? 66042);
    }).marginSymmetric(horizontal: 16.w);
  }
}
