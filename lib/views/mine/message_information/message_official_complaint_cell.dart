import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:pinchage_app/model/notice/complaint_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/utils.dart';

class MessageOfficialComplaintCell extends StatelessWidget {
  const MessageOfficialComplaintCell({
    super.key,
    required this.model,
  });

  final ComplaintModel model;

  @override
  Widget build(BuildContext context) {
    var reasonTxt = model.reason == 1
        ? '联系方式无效'
        : model.reason == 2
            ? '真人与照片不符'
            : model.reason == 3
                ? '骗路费/定金'
                : model.reason == 4
                    ? '其它原因'
                    : '';
    var complaintStatusTxt = model.status == 1
        ? '投诉已成功提交'
        : model.status == 2
            ? '投诉已通过'
            : model.status == 3
                ? '投诉未通过'
                : '';
    var statusTxt = model.status == 1
        ? '审核中'
        : model.status == 2
            ? '已通过'
            : model.status == 3
                ? '未通过'
                : '';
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
                '$reasonTxt$complaintStatusTxt',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 16.w,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                Utils.dateFmt(model.createdAt ?? '', ['mm', '月', 'dd', '日']),
                style: TextStyle(
                  color: COLOR.color_999999,
                  fontSize: 13.w,
                  fontWeight: FontWeight.w500,
                ),
              ).marginOnly(top: 10.w),
              Text(
                '被投诉人：${model.releaseUserName ?? ''}',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
              ).marginOnly(top: 3.w),
              Text(
                '审核状态：$statusTxt',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
              ).marginOnly(top: 3.w),
              Text(
                model.info ?? '',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w500,
                ),
              ).marginOnly(top: 3.w),
            ],
          ).marginAll(16.w),
        ).marginOnly(top: 10.w),
      ],
    ).marginOnly(left: 16.w, right: 16.w, bottom: 20.w);
  }
}
