/*
 * @Author: david wumingshi555888@gmail.com
 * @Date: 2025-03-02 16:34:13
 * @LastEditors: david wumingshi555888@gmail.com
 * @LastEditTime: 2025-03-03 22:12:32
 * @FilePath: /pinchage_app/lib/views/mine/mine_setting_page.dart
 * @Description: 我的设置
 * Copyright (c) 2025 by ${git_name} email: ${git_email}, All Rights Reserved.
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/assets/styles.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/diolog/loading/loading_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/setting/mine_setting_controller.dart';

import '../../../components/announcement/announcement.dart';
import '../../../components/announcement/version_update_view.dart';
import '../../../http/api/api.dart';
import '../../../model/advertisements/app_update.dart';
import '../../../utils/ad_jump.dart';

class MineSettingPage extends GetView<MineSettingController> {
  const MineSettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(
        titleText: "设置",
      ),
      body: Column(
        children: [
          _buildItem(
              title: "账号密码",
              onTap: () {
                Get.toNamed(Routes.login);
              }),
          _buildItem(
              title: "找回账号",
              onTap: () {
                Get.toNamed(Routes.retrieveaccount);
              }),
          Obx((){
            return  _buildItem(
                title: "清除缓存",
                subTitle: controller.imageCachesize.value,
                onTap: () {
                  controller.onClick(3);
                });
          }),
          if (!kIsWeb)
            Obx(() {
              return _buildItem(
                  title: "检查更新",
                  subTitle: controller.version.value,
                  onTap: () async {
                    ///检查更新
                    final resp = await LoadingView.singleton.wrap(
                        context: Get.context!,
                        asyncFunction: () async {
                          final versionModel = await Api.checkVersion();
                          // final versionModel = AppUpdateModel.test();
                          return versionModel;
                        });

                    if (resp != null && resp?.hasNewVersion == true) {
                      SmartDialog.showLoading(
                        onMask: () {
                          if (resp.isForceUpdate == true) {
                            if (resp.link?.isNotEmpty == true) {
                              jumpExternalAddress(resp.link!, null);
                            }
                            return;
                          }
                          SmartDialog.dismiss();
                        },
                        builder: (context) => VersionUpdateView(
                          model: resp,
                          dismiss: () => SmartDialog.dismiss(),
                        ),
                      );
                    } else {
                      showToast('您目前是最新版本！');
                    }
                  });
            }),
        ],
      ).marginTop(6.w),
    );
  }

  Widget _buildItem({required String title, String? subTitle, Function()? onTap}) {
    return Container(
      margin: EdgeInsets.only(left: 14.w, right: 14.w),
      height: 64.w,
      alignment: Alignment.centerLeft,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: COLOR.color_F0F0F0,
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
            text: title,
            fontSize: 14.w,
            fontWeight: FontWeight.w400,
            color: COLOR.color_333334,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (subTitle?.isNotEmpty == true)
                Text(
                  subTitle ?? "",
                  style: TextStyle(
                    fontSize: 14.w,
                    color: COLOR.color_999999,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ImageView(
                src: AppImagePath.community_arrow_right,
                width: 6.w,
                height: 10.w,
              ).paddingLeft(9.w)
            ],
          )
        ],
      ),
    ).onTap(onTap);
  }
}
