import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:pinchage_app/generate/app_image_path.dart';

import 'earn_by_sharing_page_controller.dart';

class EarnBySharingPage extends GetView<EarnBySharingPageController> {
  const EarnBySharingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: Icon(
          Icons.arrow_back_ios,
          color: COLOR.white,
          size: 20.r,
        ).onTap(() => Get.back()),
      ),
      backgroundColor: Colors.white,
      body: _bodyView(),
    );
  }

  _bodyView() {
    return SingleChildScrollView(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _shareQRView(),

          // _shareBottomView(),
        ],
      ),
    );
  }

  _shareQRView() {
    return Screenshot(
      controller: controller.screenshotController,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 1.sh,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.mine_mine_share_bg),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                150.w.verticalSpace,
                Container(
                  width: 330.w,
                  height: 485.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.mine_mine_share_center),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Column(
                    children: [
                      38.verticalSpace,
                      ImageView(
                        src: AppImagePath.mine_mine_share_text,
                        fit: BoxFit.fitWidth,
                        width: 180.w,
                      ),
                      13.verticalSpace,
                      Container(
                        width: 180.w,
                        height: 180.w,
                        padding: EdgeInsets.all(11.w),
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(AppImagePath.mine_mine_share_btn),
                            fit: BoxFit.fill,
                          ),
                        ),
                        child: Obx(() => Transform.rotate(
                              angle: -0.02,
                              child: QrImageView(
                                padding: EdgeInsets.all(1.w),
                                data: controller.shareUrl.value,
                                size: 115.w,
                                backgroundColor: Colors.white,
                              ),
                            )),
                      ),
                      12.verticalSpace,
                      Obx((){
                        return Text(
                          controller.shareUrl.value,
                          style: TextStyle(
                            color: const Color(0xFFc74e42),
                            fontSize: 16.sp,
                          ),
                        );
                      }),
                      65.verticalSpace,
                      ImageView(
                        src: AppImagePath.mine_mine_share_tips,
                        fit: BoxFit.fitWidth,
                        width: 268.w,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
              left: 0,
              right: 0,
              top: 0.78.sh,
              child: Center(
                child: ImageView(
                  src: AppImagePath.mine_mine_share_save_btn,
                  fit: BoxFit.fitWidth,
                  width: 317.w,
                ),
              ).onOpaqueTap(() => controller.onCaptureClick(
                  Get.context!, controller.screenshotController))),
        ],
      ),
    );
  }
}
