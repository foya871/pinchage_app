/*
 * @Author: wangdazhuang
 * @Date: 2025-03-03 13:53:46
 * @LastEditTime: 2025-03-04 17:18:38
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /pinchage_app/lib/views/mine/mine_group/mine_group_page.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/mine/official_community_model.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'mine_group_page_controller.dart';

class MineGroupPage extends GetView<MineGroupPageController> {
  const MineGroupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(titleText: "官方群"),
      body: Obx(
        () => GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 180 / 110,
            mainAxisSpacing: 12,
            crossAxisSpacing: 24,
          ),
          padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 30),
          itemCount: controller.ocLists.length,
          itemBuilder: (context, index) {
            OfficialCommunityModel item = controller.ocLists[index];
            return Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(12.w)),
                  border: Border.all(color: Colors.grey)),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ImageView(
                    src: AppImagePath.app_default_telegram,
                    width: 36.w,
                    height: 36.w,
                  ),
                  14.verticalSpace,
                  Text(
                    item.name ?? "",
                    style: TextStyle(fontSize: 14.sp, color: Colors.black),
                  )
                ],
              ),
            ).onOpaqueTap(() => jumpExternalAddress(item.link ?? "", null));
          },
        ),
      ),
    );
  }
}
