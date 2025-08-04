import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

import '../../../components/app_bar/app_bar_view.dart';
import '../../../components/save_screen/save_screen.dart';
import '../../../utils/app_utils.dart';
import '../../components/app_bg_view.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import '../../utils/color.dart';
import 'share_page_controller.dart';

class ShareMoneyPage extends GetView<SharePageController> {
  const ShareMoneyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: COLOR.color_161824,
      extendBodyBehindAppBar: true,
      // appBar:  AppBar(
      //   backgroundColor: Colors.transparent,
      //   leading: Icon(
      //     Icons.arrow_back_ios,
      //     color: COLOR.white,
      //     size: 20.r,
      //   ).onTap(() => Get.back()),
      // ),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Stack(
      children: [
        SizedBox(height: Get.height,),
        Screenshot(
          controller: controller.screenshotController,
          child: AppBgView(
            width: Get.width,
            height: 566.w,
            imagePath: AppImagePath.mine_user_share_save_bg,
            alignment: Alignment.bottomCenter,
            padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 37.w),
            child: Column(
              children: [
                const Spacer(),
                _buildQrCodeView(),
                16.verticalSpaceFromWidth,
                TextView(
                  text: "扫描二维码下载，链接失效自行翻墙访问",
                  color: COLOR.white,
                  fontSize: 18.w,
                ),
                _buildTipsView()
              ],
            ),
          ),
        ),
        Positioned.fill(
            child: ImageView(
          src: AppImagePath.mine_mine_share_bg,
          width: Get.width,
          height: Get.height,
          fit: BoxFit.fill,
        )),
        Positioned(
            top: 151.w,
            left: 0,
            right: 0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ImageView(
                  src: AppImagePath.mine_user_share_title,
                  height: 70.w,
                ),
                43.verticalSpaceFromWidth,
                _buildQrCodeView(),
                15.verticalSpaceFromWidth,
                TextView(
                  text: "我的推广码：${controller.inviteCode}",
                  color: COLOR.color_E2CAA0,
                  fontSize: 18.w,
                ),
                _buildSaveAndShareView().marginSymmetric(vertical: 34.w),
                _buildTipsView()
              ],
            )),
        Positioned(
          top: 44.w,
          left: 20.w,
          child: Center(
              child: Icon(
            Icons.arrow_back_ios,
            color: COLOR.white,
            size: 20.r,
          )).onTap(() => Get.back()),
        ),
      ],
    );
  }

  Widget _buildTipsView() {
    return TextView(
      text: "邀请好友注册消费，最高获得\n30%的消费收益哦！",
      color: COLOR.color_E2CAA0,
      fontSize: 18.w,
      textAlign: TextAlign.center,
    );
  }

  Widget _buildQrCodeView() {
    return Obx(() => Container(
          width: 181.w,
          height: 181.w,
          padding: EdgeInsets.all(10.w),
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(AppImagePath.mine_user_share_qr_bg),
                  fit: BoxFit.fill)),
          child: Center(
            child: controller.shareUrl.value.isEmpty
                ? ColoredBox(
                    color: Colors.white,
                    child: SizedBox(
                      width: 160.w,
                      height: 160.w,
                    ),
                  )
                : QrImageView(
                    padding: EdgeInsets.all(1.w),
                    data: controller.shareUrl.value,
                    size: 160.w,
                    backgroundColor: Colors.white,
                  ),
          ),
        ));
  }

  ///保存和分享
  Widget _buildSaveAndShareView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Image.asset(
          AppImagePath.mine_user_share_save,
          height: 45.w,
          width: 138.w,
          fit: BoxFit.fitHeight,
        ).onTap(() {
          SaveScreen.onCaptureClick(
              Get.context!, controller.screenshotController,
              isBack: false);
        }),
        Image.asset(
          AppImagePath.mine_user_share_copy,
          height: 45.w,
          width: 138.w,
          fit: BoxFit.fitHeight,
        ).onTap(() {
          AppUtils.copyToClipboard(controller.shareUrl.value);
        }),
      ],
    );
  }

  _buildAppBar() {
    return AppBarView(
        // titleText: "分享推广",
        // actions: [
        //   TextButton(
        //       onPressed: () {
        //         Get.toNamed(Routes.invitationRecord);
        //       },
        //       child: Text(
        //         "我的推广",
        //         style: TextStyle(
        //           color: Colors.white,
        //           fontSize: 14.w,
        //         ),
        //       ))
        // ],
        );
  }
}
