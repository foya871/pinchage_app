// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:pinchage_app/utils/color.dart';

class PublishInputView extends StatelessWidget {
  PublishInputView({
    super.key,
    required this.text,
    required this.placeholder,
    this.rightWidget,
    this.editEnable = true,
    this.inputType = TextInputType.text,
  });

  final RxString text;
  final String placeholder;
  final Widget? rightWidget;
  final bool editEnable;
  final TextInputType inputType;

  final TextEditingController editingController = TextEditingController();

  _buildCircel() {
    return Container(
      width: 5.w,
      height: 5.w,
      decoration: const BoxDecoration(
        color: COLOR.color_C74E42,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildInputView() {
    return Obx(() {
      editingController.text = text.value;
      return Expanded(
        child: TextField(
          enabled: editEnable,
          controller: editingController,
          keyboardType: inputType,
          onChanged: (value) {
            text.value = value;
          },
          style: TextStyle(
            fontSize: 15.w,
            color: COLOR.color_333333,
          ),
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: TextStyle(
              fontSize: 15.w,
              color: COLOR.color_999999,
            ),
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.zero,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60.w,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            children: [
              _buildCircel(),
              10.w.horizontalSpace,
              _buildInputView(),
              10.w.horizontalSpace,
              if (rightWidget != null) rightWidget!,
            ],
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Divider(
              color: COLOR.color_E6DFDA,
              height: 1.w,
            ),
          )
        ],
      ),
    );
  }
}
