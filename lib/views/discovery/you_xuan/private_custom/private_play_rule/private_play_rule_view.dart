import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../../utils/color.dart';
import 'private_play_rule_controller.dart';

class PrivatePlayRulePage extends StatelessWidget {
  PrivatePlayRulePage({Key? key}) : super(key: key);

  final PrivatePlayRuleController controller =
      Get.put(PrivatePlayRuleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('玩法规则'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.w),
          child: Divider(
            height: 1.w,
            color: COLOR.color_F0F0F0,
          ),
        ),
      ),
      body: ImageView(
              src: AppImagePath.discovery_other_rules,
              fit: BoxFit.contain,
              width: 370.w,
              height: 276.w)
          .marginTop(20.w)
          .marginLeft(16.w),
    );
  }
}
