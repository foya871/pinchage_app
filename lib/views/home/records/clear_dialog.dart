import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/popup/dialog/abstract_dialog.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/color.dart';

class ClearDialog extends AbstractDialog<void> {
  final String title;
  final String desc;
  final String cancelText;
  final String confirmText;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;

  ClearDialog({
    required this.title,
    required this.desc,
    this.cancelText = '取消',
    this.confirmText = '确定',
    this.onCancel,
    this.onConfirm,
  }) : super(
          blur: true,
          barrierDismissible: true,
          borderRadius: BorderRadius.circular(16.w),
        );

  @override
  Widget build() {
    return Container(
      width: 330.w,
      height: 188.w,
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage(AppImagePath.home_clear_record_back),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(16.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 25.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18.w,
              fontWeight: FontWeight.w500,
              color: COLOR.color_333333,
            ),
          ),
          15.w.verticalSpaceFromWidth,
          Text(
            desc,
            style: TextStyle(
              fontSize: 14.w,
              color: COLOR.color_333333,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              EasyButton(
                cancelText,
                width: 132.w,
                height: 44.w,
                textStyle: TextStyle(
                    fontSize: 15.w,
                    color: Colors.white,
                    fontWeight: FontWeight.w500),
                backgroundColor: COLOR.color_C74E42,
                borderRadius: BorderRadius.circular(44.w / 2),
                onTap: () {
                  Get.back();
                  onCancel?.call();
                },
              ),
              EasyButton(
                confirmText,
                width: 132.w,
                height: 44.w,
                textStyle: TextStyle(
                    fontSize: 15.w,
                    color: Colors.white,
                    fontWeight: FontWeight.w500),
                backgroundColor: COLOR.color_C74E42,
                borderRadius: BorderRadius.circular(44.w / 2),
                onTap: () {
                  Get.back();
                  onConfirm?.call();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
