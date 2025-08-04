import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../generate/app_image_path.dart';
import '../../../model/community/meet_user_model.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';

/// share 不显示左上角角标
/// person 左上角显示评分
/// store 左上角显示接单数
enum TeaCellType { share, person, store }

class TeaFriendsCell extends StatelessWidget {
  const TeaFriendsCell({super.key, required this.model, required this.type});

  final MeetUserModel model;
  final TeaCellType type;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 174.w,
      // width: double.infinity,
      decoration: BoxDecoration(
          border: Border.all(color: COLOR.hexColor("#F1F1F1"), width: 1.w),
          borderRadius: BorderRadius.circular(9.w),
          image: const DecorationImage(
              image: AssetImage(AppImagePath.discovery_teas_cell_bg),
              fit: BoxFit.fill)),
      child: Stack(
        children: [
          Positioned.fill(
              child: Row(
            children: [
              Container(
                decoration: BoxDecoration(
                    color: COLOR.color_F0F0F0,
                    borderRadius: BorderRadius.circular(70.w)),
                width: 140.w,
                height: 140.w,
                child: ImageView(
                  src: model.logo ?? "",
                  borderRadius: BorderRadius.circular(70.w),
                  width: 136.w,
                  height: 136.w,
                  defaultPlace: AppImagePath.app_default_placeholder,
                ),
              ).marginOnly(left: 10.w, right: 16.w),
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                          height: 28.w,
                          decoration: const BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage(
                                      AppImagePath.discovery_teas_cell_top_bg),
                                  fit: BoxFit.fill)),
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: TextView(
                              text: model.nickName ?? "",
                              color: COLOR.white,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              fontWeight: FontWeight.w600,
                              fontSize: 16.w))
                      .marginTop(10.w),
                  TextView(
                          text: "类型：${model.meetUserType ?? ""}",
                          color: COLOR.color_666666,
                          fontSize: 12.w)
                      .marginTop(10.w),
                  TextView(
                          text: "地址：${model.cityName ?? ""}",
                          color: COLOR.color_666666,
                          fontSize: 12.w)
                      .marginTop(4.w),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextView(
                          text: '价格：',
                          fontSize: 12.w,
                          color: COLOR.color_666666),
                      Expanded(
                        child: TextView(
                            text:
                                "${model.price ?? 0}/P ${model.nightPrice ?? 0}/包夜",
                            fontSize: 12.w,
                            color: COLOR.color_DDA152,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1),
                      ),
                    ],
                  ).marginTop(4.w),
                  TextView(
                          text: "服务项目：${model.serviceTags?.join(',') ?? ""}",
                          color: COLOR.color_666666,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          fontSize: 12.w)
                      .marginTop(4.w),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(AppImagePath.discovery_ic_locked,
                          width: 12.w),
                      TextView(
                              text: Utils.numFmt(model.lockNum ?? 0),
                              color: COLOR.color_666666,
                              fontSize: 12.w)
                          .marginLeft(3.w),
                      16.horizontalSpace,
                      Image.asset(AppImagePath.discovery_ic_fav, width: 12.w),
                      TextView(
                              text: Utils.numFmt(model.bu ?? 0),
                              color: COLOR.color_666666,
                              fontSize: 12.w)
                          .marginLeft(3.w),
                      16.horizontalSpace,
                      Expanded(
                        child: TextView(
                          text: "${Utils.dateAgo(model.createdAt ?? "")}更新",
                          color: COLOR.color_666666,
                          fontSize: 12.w,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                    ],
                  ).marginTop(5.w)
                ],
              ).marginRight(10))
            ],
          )),
          if (type == TeaCellType.person || type == TeaCellType.store)
            Positioned(
                left: 0,
                top: 0,
                child: Container(
                  height: 18.w,
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(
                      horizontal: type == TeaCellType.person ? 8.w : 5.w),
                  decoration: BoxDecoration(
                      color: type == TeaCellType.person
                          ? COLOR.color_FF4340
                          : COLOR.color_DDA152,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(6.w),
                          topRight: Radius.circular(
                              type == TeaCellType.person ? 0 : 2.w),
                          bottomLeft: Radius.circular(
                              type == TeaCellType.person ? 0 : 2.w),
                          bottomRight: Radius.circular(6.w))),
                  child: TextView(
                    text: type == TeaCellType.person
                        ? "${model.authScore ?? 0}分"
                        : "成交${model.lockNum ?? 0}单",
                    color: COLOR.white,
                    fontSize: 10.w,
                  ),
                ))
        ],
      ),
    ).onTap(() {
      Get.toMeetGirlUserDetail(meetUserId: model.meetUserId ?? 0);
    }).marginSymmetric(horizontal: 16.w);
  }
}
