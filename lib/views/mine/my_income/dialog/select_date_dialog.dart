import 'package:date_format/date_format.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_base_dialog.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_selectable_picker_view.dart';

import '../../my_appointment/views/cupertino_date_picker.dart';

enum DateTimeStyle {
  yearMonth,
  yearMonthDay,
  yearMonthDayHM,
}

class SelectDateDialog extends PublishSelectBaseDialog {
  // final List<List<String>> dateColumns;
  final DateTimeStyle style;

  SelectDateDialog({required this.style}) : super(title: '选择日期');

  DateTime? dateTime;

  @override
  Widget buildPickerView() {
    return SizedBox(
      height: 260.w,
      child: CupertinoDateTimeSelector(
        units: const ['', '月'],
        minDateTime: DateTime(2025),
        style: style,
        itemHeight: 50.w,
        maxDateTime: DateTime.now(),
        initialDateTime: DateTime.now(),
        onDateTimeChanged: (selectedDateTime) {
          dateTime = selectedDateTime;

          logger.i("selectDateTime=${dateTime.toString()}");
        },
      ),
    );
  }

  @override
  DateTime? onConfirm() {
    return dateTime;
  }
}
