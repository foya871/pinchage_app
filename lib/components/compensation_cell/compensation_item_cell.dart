import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';

import '../../utils/color.dart';
import '../../utils/logger.dart';
import '../diolog/dialog.dart';
import '../image_view.dart';
import '../../model/community/meet_user_model.dart';

class CompensationItemCell extends StatelessWidget {
  const CompensationItemCell({super.key, required this.model});
  final MeetUserModel model;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12.w),
        topRight: Radius.circular(12.w),
        bottomLeft: Radius.circular(6.w),
        bottomRight: Radius.circular(6.w),
      ),
      child: GestureDetector(
        onTap: () {
          Get.toMeetGirlUserDetail(meetUserId: model.meetUserId ?? 0);
        },
        child: SizedBox(
          width: 180.w,
          height: 280.w,
          child: Stack(
            children: [
              Positioned.fill(
                  child: Container(
                decoration: BoxDecoration(
                  color: COLOR.color_FFFCF9,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12.w),
                    topRight: Radius.circular(12.w),
                    bottomLeft: Radius.circular(6.w),
                    bottomRight: Radius.circular(6.w),
                  ),
                  border: Border.all(
                    color: COLOR.color_F2E9E1,
                    width: 1.4.w,
                  ),
                ),
              )),
              ImageView(
                src: model.logo ?? '',
                vertical: true,
                height: 212.w,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              if (model.videoCert == true)
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  height: 221.w,
                  child: Container(
                    alignment: Alignment.center,
                    child: ImageView(
                      src: AppImagePath.discovery_other_play,
                      width: 30.w,
                      height: 30.w,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              if (model.indemnity == true)
                Positioned(
                  left: 0,
                  top: 0,
                  width: 66.w,
                  height: 18.w,
                  child: ImageView(
                    src: AppImagePath.discovery_other_indemnity,
                    width: 66.w,
                    height: 18.w,
                  ),
                ),
              Positioned(
                left: 5.w,
                top: 188.w,
                height: 16.w,
                child: Container(
                  padding: EdgeInsets.only(left: 4.w, right: 4.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: COLOR.color_DDA152,
                    borderRadius: BorderRadius.circular(2.w)),
                  child: TextView(
                    text: '成交${model.lockNum ?? '0'}单',
                    fontSize: 10.w,
                    color: COLOR.white,
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.only(
                    left: 10.w,
                    right: 10.w,
                    bottom: 9.w,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextView(
                        text: model.nickName ?? '',
                        fontSize: 13.w,
                        color: COLOR.color_333333,
                        fontWeight: FontWeight.w500,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 3.w),
                      TextView(
                        text:
                            '年龄${model.age ?? ''} 身高${model.heightNum ?? ''}cm ${model.bust ?? ''}罩杯',
                        fontSize: 10.w,
                        color: COLOR.color_666666,
                        fontWeight: FontWeight.w400,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 3.w),
                      TextView(
                        text:
                            '价格:${model.price ?? '??'}/P ${model.nightPrice ?? '??'} /包夜',
                        fontSize: 10.w,
                        color: COLOR.color_C74E42,
                        fontWeight: FontWeight.w500,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
