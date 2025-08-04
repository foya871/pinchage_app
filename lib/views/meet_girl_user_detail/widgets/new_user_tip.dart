import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/generate/app_image_path.dart';

class NewUserTipWidget extends StatelessWidget {
  const NewUserTipWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          AppImagePath.icons_ic_new_user_tip,
          width: 34.w,
        ),
        SizedBox(
          width: 9.3.w,
        ),
        Expanded(
          child: Text(
            "新手请先看防骗攻略，谨记“先服务后给钱”原则，先给钱被骗，平台概不负责",
            maxLines: 2,
            textAlign: TextAlign.left,
            style: TextStyle(fontSize: 12.w, color: const Color(0xff666666)),
          ),
        )
      ],
    );
  }
}
