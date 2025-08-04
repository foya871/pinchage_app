import 'package:get/get.dart';
import 'package:pinchage_app/assets/styles.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/utils/extension.dart';

class AppBarView extends StatelessWidget implements PreferredSizeWidget {
  Widget? title;
  String? titleText;
  double? titleSpacing;
  List<Widget>? actions;
  PreferredSizeWidget? bottom;
  double? elevation;
  bool? primary;
  bool? isShowBottomLine;
  Color? backgroundColor;

  AppBarView({
    this.title,
    this.titleText,
    this.titleSpacing,
    this.actions,
    this.elevation,
    this.bottom,
    this.primary,
    this.isShowBottomLine,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      title: title ??
          Text(
            titleText ?? '',
            overflow: TextOverflow.ellipsis,
            style: kTextStyle(
              COLOR.color_333333,
              fontsize: 18.w,
              weight: FontWeight.w600,
            ),
          ),
      leading: Icon(
        Icons.arrow_back_ios,
        color: COLOR.color_333333,
        size: 20.r,
      ).onTap(() => Get.back()),
      titleSpacing: titleSpacing,
      actions: actions,
      bottom: isShowBottomLine == true
          ? PreferredSize(
              preferredSize: preferredSize,
              child: Divider(
                color: COLOR.color_F0F0F0,
                thickness: 1.h,
              ),
            )
          : bottom,
      elevation: elevation ?? 0,
      primary: primary ?? true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
