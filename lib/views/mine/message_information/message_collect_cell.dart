import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/circle_image.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/model/notice/notice_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/utils.dart';

class MessageCollectCell extends StatelessWidget {
  const MessageCollectCell({
    super.key,
    required this.model,
  });

  final NoticeModel model;

  @override
  Widget build(BuildContext context) {
    return Row(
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
