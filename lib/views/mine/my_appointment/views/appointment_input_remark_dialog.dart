import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/components/multiline_input_view.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_base_dialog.dart';

class AppointmentInputRemarkDialog extends PublishSelectBaseDialog<String> {
  AppointmentInputRemarkDialog(this.initialRemark) : super(title: '填写备注信息');

  final String? initialRemark;

  String? remark;

  @override
  Widget buildPickerView() {
    remark = initialRemark;
    return MultilineInputView(
      height: 90.w,
      backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(5.w),
      initialText: initialRemark ?? '',
      textStyle: TextStyle(
        color: COLOR.color_333333,
        fontSize: 14.w,
        fontWeight: FontWeight.w500,
      ),
      maxLength: 40,
      hintText: '填写备注信息',
      hintTextStyle: TextStyle(
        color: COLOR.color_999999,
        fontSize: 14.w,
      ),
      onChanged: (text) {
        remark = text;
      },
    );
  }

  @override
  String? onConfirm() {
    return remark;
  }
}
