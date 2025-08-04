import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/assets/styles.dart';
import 'package:pinchage_app/components/circle_image.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/notice/notice_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/utils.dart';

class MessageEvaluateCell extends StatelessWidget {
  const MessageEvaluateCell({
    super.key,
    required this.model,
  });

  final NoticeModel model;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              model.producerLogo ?? '',
              size: 45.w,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Text(
                        model.producerName ?? '',
                        style: TextStyle(
                          color: COLOR.color_333333,
                          fontSize: 16.w,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '收藏了你',
                        style: TextStyle(
                          color: COLOR.color_666666,
                          fontSize: 16.w,
                          fontWeight: FontWeight.w600,
                        ),
                      ).marginOnly(left: 10.w),
                    ],
                  ),
                  Text(
                    Utils.dateAgo(model.createdAt ?? ''),
                    style: TextStyle(
                      color: COLOR.color_999999,
                      fontSize: 12.w,
                    ),
                  ).marginOnly(top: 2.w),
                ],
              ).marginOnly(left: 10.w),
            ),
          ],
        ),
        Column(
          children: <Widget>[
            if (model.content != null && model.content != '')
              Text(
                model.content ?? '',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 16.w,
                ),
              ).marginOnly(top: 10.w),
            if (model.quoteMsg != null)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: double.infinity,
                    height: 60.w,
                    decoration: BoxDecoration(
                      color: const Color(0xff999999).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(5.w),
                    ),
                    child: Row(
                      children: <Widget>[
                        if (model.quoteMsg!.quoteSubImg != null &&
                            model.quoteMsg!.quoteSubImg != '')
                          ImageView(
                            src: model.quoteMsg!.quoteSubImg ?? '',
                            width: 50.w,
                            height: 50.w,
                            borderRadius: Styles.borderRadius.xs,
                          ).marginOnly(right: 10.w),
                        Expanded(
                          child: Text(
                            model.quoteMsg!.quoteSubContent ?? '',
                            style: TextStyle(
                              color: COLOR.color_333333,
                              fontSize: 14.w,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ).marginOnly(left: 10.w, right: 10.w),
                  ),
                  Container(
                    width: 57.w,
                    height: 27.w,
                    decoration: BoxDecoration(
                      color: COLOR.color_EEEEEE,
                      borderRadius: BorderRadius.circular(13.w),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          '回复',
                          style: TextStyle(
                            color: COLOR.color_333333,
                            fontSize: 12.w,
                          ),
                        ),
                        Image.asset(
                          AppImagePath.community_arrow_right,
                          width: 12.w,
                          height: 12.w,
                        ),
                      ],
                    ),
                  ).marginOnly(top: 10.w),
                ],
              ).marginOnly(top: 10.w).onOpaqueTap(() {
                if (model.quoteMsg!.quoteSubLinkType == 1) {
                  Get.toCommunityDetail(
                      dynamicId: model.quoteMsg!.quoteSubId ?? 0);
                } else if (model.quoteMsg!.quoteSubLinkType == 2) {
                  Get.toPlayVideo(videoId: model.quoteMsg!.quoteSubId ?? 0);
                }
              }),
          ],
        ).marginOnly(left: 55.w),
      ],
    ).marginOnly(left: 16.w, right: 16.w, bottom: 20.w).onOpaqueTap(() {
      if (model.producerIdentity == 1) {
        //博主详情
        Get.toBloggerDetail(userId: model.producerUserId ?? 0);
      } else {
        EasyToast.show('当前用户不是博主，不能查看');
      }
    });
  }
}
