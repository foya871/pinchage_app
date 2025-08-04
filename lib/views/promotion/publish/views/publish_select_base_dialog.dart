import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/popup/bottomsheet/abstract_bottom_sheet.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

abstract class PublishSelectBaseDialog<T> extends AbstractBottomSheet<T> {
  final String title;

  PublishSelectBaseDialog({
    required this.title,
    super.isDismissible,
    super.barrierColor,
    super.backgroundColor = Colors.white,
    super.borderRadius = const BorderRadius.vertical(top: Radius.circular(16)),
    super.ignoreSafeArea = false,
    super.isScrolledControlled = true,
  });

  Widget buildPickerView();

  T? onConfirm();

  @override
  Widget build() {
    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: borderRadius,
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 23.w),
        child: Stack(alignment: Alignment.topCenter, children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(),
              30.w.verticalSpaceFromWidth,
              Flexible(child: buildPickerView()),
              45.w.verticalSpaceFromWidth,
              _buildConfirmButton(),
            ],
          ),
          Positioned(
            right: 0,
            top: 0,
            child: ImageView(
              src: AppImagePath.discovery_signin_close,
              width: 30.w,
              height: 30.w,
            ).onOpaqueTap(() {
              Get.back();
            }),
          )
        ]),
      ),
    );
  }

  Widget _buildHeader() {
    return TextView(
      text: title,
      style: TextStyle(
        fontSize: 18.w,
        fontWeight: FontWeight.w500,
        color: COLOR.color_333333,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildConfirmButton() {
    return EasyButton(
      "确定",
      backgroundColor: COLOR.color_C74E42,
      height: 44.w,
      width: 369.w,
      borderRadius: BorderRadius.circular(44.w / 2),
      textStyle: TextStyle(
        color: Colors.white,
        fontSize: 15.w,
        fontWeight: FontWeight.w500,
      ),
      onTap: () {
        final res = onConfirm();
        Get.back(result: res);
      },
    );
  }
}
