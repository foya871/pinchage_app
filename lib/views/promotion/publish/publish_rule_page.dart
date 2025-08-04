import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';

class PublishRulePage extends StatelessWidget {
  const PublishRulePage({super.key});

  final rules = """
1.会员才能够发布资源
2.官方会根据地点、颜值等综合评估设置一定金币，用户解锁金币后您将会获得一定比例的收益。
3.官方会根据地点、颜值等综合评估设置一定
金币，用户解锁金币后您将会获得一定比例的收益
""";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "发布规则"),
        bottom: PreferredSize(
          preferredSize: Size.zero,
          child: Divider(
            color: Colors.black.withValues(alpha: 0.15),
            height: 0.5.w,
          ),
        ),
      ),
      body: TextView(
        text: rules,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 14.w,
          height: 1.6,
        ),
      ).paddingOnly(
        top: 22.w,
        left: 16.w,
        right: 20.w,
      ),
    );
  }
}
