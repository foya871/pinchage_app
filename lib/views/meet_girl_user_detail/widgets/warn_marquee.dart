import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WarnMarqueeWidget extends StatelessWidget {
  const WarnMarqueeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34.w,
      color: const Color(0xfff4e4d4),
      alignment: Alignment.centerLeft,
      // padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Marquee(
        text: "温馨提示：花苑茶贴信息图片仅供参考，要求照片和本人差别不大的客官",
        style: TextStyle(fontSize: 12.w, color: const Color(0xffc74e42)),
        scrollAxis: Axis.horizontal,
        crossAxisAlignment: CrossAxisAlignment.center,
        blankSpace: 20.0,
        velocity: 30.0,
        pauseAfterRound: const Duration(seconds: 1),
        startPadding: 10.0,
        accelerationDuration: const Duration(seconds: 1),
        accelerationCurve: Curves.linear,
        decelerationDuration: const Duration(milliseconds: 500),
        decelerationCurve: Curves.easeOut,
      ),
    );
  }
}
