import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/color.dart';

import '../../../routes/routes.dart';
import '../../../utils/extension.dart';

class AiAppBar extends AppBar {
  static List<Widget> buildActions() => [
        Text(
          '记录',
          style: TextStyle(
            fontSize: 14.w,
            color: COLOR.color_666666,
            fontWeight: FontWeight.w400,
          ),
        ).baseMarginR.onTap(() => Get.toNamed(Routes.aiRecord)),
      ];

  AiAppBar({super.key, String? title, bool actions = true})
      : super(
          title: Text(
            title ?? 'AI生成，满足你的性幻想',
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 17.w,
              fontWeight: FontWeight.w500,
            ),
          ),
          actions: actions ? buildActions() : null,
        );
}
