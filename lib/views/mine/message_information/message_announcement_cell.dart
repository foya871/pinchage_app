import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/model/announcement/announcement.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/utils.dart';
import 'package:pinchage_app/views/mine/message_information/no_underline_text.dart';

class MessageAnnouncementCell extends StatelessWidget {
  const MessageAnnouncementCell({
    super.key,
    required this.model,
  });

  final AnnouncementModel model;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(
          Utils.dateFmt(model.createdAt ?? '',
              ['yyyy', '年', 'mm', '月', 'dd', '日', '  ', 'HH', ':', 'mm']),
          style: TextStyle(
            color: COLOR.color_999999,
            fontSize: 13.w,
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: COLOR.white,
            border: Border.all(
              color: COLOR.color_F3EEEA,
              width: 1.2.w,
            ),
            borderRadius: BorderRadius.circular(6.w),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                model.name ?? '',

                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 16.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
              NoUnderlineText(
                textContent: model.content ?? '',
              ).marginOnly(top: 10.w),
            ],
          ).marginAll(14.w),
        ).marginOnly(top: 10.w),
      ],
    ).marginOnly(left: 16.w, right: 16.w, bottom: 14.w);
  }
}
