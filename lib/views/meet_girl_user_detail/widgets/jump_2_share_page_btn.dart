import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/routes/routes.dart';

class Jump2SharePageBtnWidget extends StatelessWidget {
  const Jump2SharePageBtnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: () {
          Get.toShare();
        },
        child: Text(
          '分享',
          style: TextStyle(
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
              color: const Color(0xffce5140)),
        ));
  }
}
