import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../components/text_view.dart';
import '../../../model/community/community_model.dart';
import '../../../utils/color.dart';
import 'community_bottom_cell.dart';
import 'community_content_cell.dart';
import 'community_picture_cell.dart';
import 'community_top_cell.dart';

class CommunityCell extends StatelessWidget {
  const CommunityCell({
    super.key,
    required this.model,
    this.showNotPass = false,
    this.isNeedNotify = false,
  });

  final CommunityModel model;
  final bool showNotPass;
  final bool isNeedNotify;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        CommunityTopCell(model: model, isNeedNotify: isNeedNotify)
            .marginSymmetric(horizontal: 16.w),
        CommunityContentCell(
          data: model,
        ).marginOnly(left: 16.w, top: 10.w, right: 16.w),
        // Text(
        //   model.title ?? '',
        //   style: TextStyle(
        //     color: COLOR.color_333333,
        //     fontSize: 13.w,
        //   ),
        // ),
        CommunityPictureCell(
          model: model,
        ),
        CommunityBottomCell(
          model: model,
          isShowTopic: true,
        ).marginOnly(left: 16.w, top: 10.w, right: 16.w),
        Visibility(
          visible: showNotPass == true,
          child: Container(
            width: double.infinity,
            constraints: BoxConstraints(
              minHeight: 36.w,
            ),
            decoration: BoxDecoration(
              color: COLOR.color_333333,
              borderRadius: BorderRadius.circular(8.w),
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: TextView(
                text: "审核失败原因：${model.notPass}",
                color: COLOR.color_f50d4b,
                fontSize: 12.w,
              ).marginSymmetric(horizontal: 8.w, vertical: 9.w),
            ),
          ),
        ).marginOnly(top: 12.w, left: 16.w, right: 16.w),
        Divider(
          color: COLOR.color_E6DFDA,
          thickness: 1.w,
          height: 0.w,
        ).marginOnly(top: 3.w, bottom: 14.w),
      ],
    ).onOpaqueTap(() => Get.toCommunityDetail(dynamicId: model.dynamicId ?? 1));
  }
}
