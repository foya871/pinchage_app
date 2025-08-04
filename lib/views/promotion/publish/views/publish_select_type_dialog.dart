import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/model/meet/meet_type_model.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_base_dialog.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_selectable_wrap_options.dart';

class PublishSelectTypeDialog extends PublishSelectBaseDialog {
  final List<MeetTypeModel> options;

  MeetTypeModel? tag;

  PublishSelectTypeDialog(this.options) : super(title: '选择类型');

  @override
  Widget buildPickerView() {
    tag = options.first;
    return SelectableWrapOptions<MeetTypeModel>(
      options: options,
      spacing: 8.w,
      isMultiSelect: false,
      labelBuilder: (element) {
        return element.typeName ?? "";
      },
      onChanged: (element) {
        tag = element.first;
      },
    );
  }

  @override
  MeetTypeModel? onConfirm() {
    return tag;
  }
}
