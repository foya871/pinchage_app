import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/model/discovery/filter_critera_model.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_base_dialog.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_selectable_wrap_options.dart';

class PublishSelectProjectDialog extends PublishSelectBaseDialog {
  final List<UserTags> options;

  List<UserTags> tags = [];

  PublishSelectProjectDialog({
    required this.options,
    this.tags = const [],
  }) : super(title: '选择项目');

  @override
  Widget buildPickerView() {
    return SelectableWrapOptions<UserTags>(
      options: options,
      initialSelected: tags,
      spacing: 8.w,
      isMultiSelect: true,
      labelBuilder: (element) {
        return element.tagName ?? "";
      },
      onChanged: (element) {
        tags = element;
      },
    );
  }

  @override
  List<UserTags> onConfirm() {
    return tags;
  }
}
