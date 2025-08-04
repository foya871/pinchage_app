import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/views/mine/my_appointment/views/cupertino_date_picker.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_base_dialog.dart';

class AppointmentSelectDateDialog extends PublishSelectBaseDialog {
  AppointmentSelectDateDialog(this.initialDateTime) : super(title: '选择预约时间');

  final DateTime? initialDateTime;

  DateTime? selected;

  @override
  Widget buildPickerView() {
    selected = initialDateTime;
    return SizedBox(
      height: 310.w,
      child: CupertinoDateTimeSelector(
        initialDateTime: initialDateTime ?? DateTime.now(),
        minDateTime: DateTime.now(),
        maxDateTime: DateTime(2100),
        onDateTimeChanged: (selectedDateTime) {
          selected = selectedDateTime;
        },
      ),
    );
  }

  @override
  DateTime? onConfirm() {
    return selected;
  }
}
