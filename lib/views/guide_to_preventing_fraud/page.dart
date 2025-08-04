import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/generate/app_image_path.dart';

class GuideToPreventingFraudPage extends StatelessWidget {
  const GuideToPreventingFraudPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('防骗指南'),
      ),
      body: SingleChildScrollView(
        padding:
            EdgeInsets.only(left: 16.w, right: 16.w, top: 16.w, bottom: 100.w),
        child: Image.asset(AppImagePath.mine_guide_to_preventing_fraud),
      ),
    );
  }
}
