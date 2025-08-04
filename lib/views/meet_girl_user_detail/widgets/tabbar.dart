import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';

class TabBarWidget extends GetView<MeetGirlUserDetailController> {
  TabBarWidget({super.key, required this.meetUserId})
      : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  @override
  Widget build(BuildContext context) {
    return TabBar(
      tabAlignment: TabAlignment.start,
      isScrollable: true,
      labelStyle: TextStyle(
        fontSize: 16.w,
        color: const Color(0xff666666),
      ),
      unselectedLabelStyle: TextStyle(
        fontSize: 16.w,
        color: const Color(0xff333333),
      ),
      indicatorSize: TabBarIndicatorSize.label,
      indicatorPadding: EdgeInsets.only(
        top: 12.w,
      ),
      indicator: const BoxDecoration(
          color: Colors.transparent,
          image: DecorationImage(
              scale: 3,
              alignment: Alignment.topRight,
              image: AssetImage(
                AppImagePath.icons_ic_tabbar_indicator,
              ))),
      dividerHeight: 0,
      tabs: controller.tabNames.map((e) => Tab(text: e)).toList(),
    );
  }
}
