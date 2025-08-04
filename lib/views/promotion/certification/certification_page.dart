import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/promotion/certification/certification_controller.dart';

class CertificationPage extends GetView<CertificationController> {
  const CertificationPage({super.key});

  _buildAppBar() {
    return AppBar(
      title: TextView(text: controller.title),
      backgroundColor: Colors.transparent,
    );
  }

  _buildDesc() {
    return AppBgView(
      border: Border.all(color: COLOR.color_636363),
      borderRadius: BorderRadius.circular(8.w),
      padding: EdgeInsets.only(
        top: 17.w,
        left: 10.w,
        right: 13.w,
        bottom: 10.w,
      ),
      child: TextView(
        text: controller.desc,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 14.w,
          height: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBgView(
        imagePath: AppImagePath.promotion_share_back,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildAppBar(),
            _buildDesc(),
            20.w.verticalSpaceFromWidth,
            TextView(
              text: "他门已经在赚钱啦！",
              color: Colors.black,
              fontSize: 16.w,
              fontWeight: FontWeight.w500,
            ),
            15.w.verticalSpaceFromWidth,
            TextView(
              text: "*如果无法正常打开网站，请使用google浏览器打开*",
              color: COLOR.color_333333,
              fontSize: 14.w,
            ),
            15.w.verticalSpaceFromWidth,
            TextView(
              text: "1.下载openIM app",
              color: COLOR.color_333333,
              fontSize: 14.w,
            ),
            15.w.verticalSpaceFromWidth,
            ImageView(
              src: AppImagePath.promotion_download,
              width: 200.w,
              height: 48.w,
            ).onOpaqueTap(() {
              jumpExternalAddress(controller.downloadUrl?.value ?? "", null);
            }),
            15.w.verticalSpaceFromWidth,
            Obx(
              () => TextView(
                text:
                    "2.下载成功后，复制以下账号ID（需要互加好友才能正常聊天，工作人员看到你的添加请求后会加你好友，注意通过验证信息即可）\nopenIM 账号ID：${controller.account?.value ?? ""}",
                color: COLOR.color_333333,
                fontSize: 14.w,
              ),
            ),
          ],
        ).paddingHorizontal(16.w),
      ),
    );
  }
}
