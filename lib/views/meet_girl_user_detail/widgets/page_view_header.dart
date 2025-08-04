import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/env/environment_service.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../controller.dart';
import '../player/player.dart';

class PageViewHeader extends GetView<MeetGirlUserDetailController> {
  PageViewHeader({
    super.key,
    required this.meetUserId,
  }) : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  Widget _buildFullScreenPageView(int initialPage) => SizedBox(
        width: Get.width,
        height: Get.height,
        child: Stack(
          children: [
            PageView(
              controller: PageController(initialPage: initialPage),
              onPageChanged: (index) {
                controller.currentPageIndex.value = index + 1;
              },
              children: [
                if (controller.meetUserDetail.value.certVideo != null &&
                    controller.meetUserDetail.value.certVideo?.coverImg != null)
                  VideoPlayer(
                    controllerTag: controller.playerControllerTag,
                    videoUrl: Environment.buildAuthPlayUrlString(
                      videoUrl:
                          controller.meetUserDetail.value.certVideo?.url ?? '',
                      authKey:
                          controller.meetUserDetail.value.certVideo?.authKey ??
                              '',
                    ),
                    videoId: 100,
                    width: Get.width,
                    height: Get.height,
                    fit: BoxFit.fitWidth,
                  ),
                for (var item in controller.meetUserDetail.value.bgImgs ?? [])
                  _buildImage(item.url ?? '')
              ],
            ),
            Positioned(
              top: controller.horizontalPadding.left * 4,
              left: controller.horizontalPadding.left,
              width: 30.w,
              height: 30.w,
              child: GestureDetector(
                onTap: () {
                  SmartDialog.dismiss(
                    tag: controller.fullScreenPageViewDialogTag,
                  );
                },
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                ),
              ),
            )
          ],
        ),
      );

  Widget _buildVideoCover() => Stack(
        children: [
          _buildImage(
              controller.meetUserDetail.value.certVideo?.coverImg ?? ''),
          Positioned(
              width: 62.w,
              height: 62.w,
              left: Get.width / 2 - 31.w,
              top: controller.aboutAspectRatioComputedHeight / 2 - 31.w,
              child: GestureDetector(
                onTap: () {
                  /// 播放视频
                  SmartDialog.show(
                    tag: controller.fullScreenPageViewDialogTag,
                    clickMaskDismiss: false,
                    builder: (context) {
                      return _buildFullScreenPageView(0);
                    },
                  );
                },
                child: Image.asset(
                  AppImagePath.icons_ic_paay,
                ),
              ))
        ],
      );

  Widget _buildImage(String src) => ImageView(
        src: src,
        width: double.infinity,
      );

  Widget _buildPageViewIndicator() => Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xff000000).withValues(alpha: 0.4),
          borderRadius: BorderRadius.all(Radius.circular(10.w)),
        ),
        child: Obx(() => Text(
              '${controller.currentPageIndex.value}/${controller.totalPageIndex}',
              style: TextStyle(
                fontSize: 12.w,
                color: const Color(0xffffffff),
              ),
            )),
      );

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: controller.aspectRatio,
      child: Stack(
        children: [
          Obx(() => PageView(
                controller: controller.pageController,
                children: [
                  if (controller.meetUserDetail.value.certVideo != null &&
                      controller.meetUserDetail.value.certVideo?.coverImg !=
                          null)
                    _buildVideoCover(),
                  for (var item in controller.meetUserDetail.value.bgImgs ?? [])
                    GestureDetector(
                      onTap: () {
                        SmartDialog.show(
                          tag: controller.fullScreenPageViewDialogTag,
                          clickMaskDismiss: false,
                          builder: (context) {
                            return _buildFullScreenPageView(
                                controller.currentPageIndex.value - 1);
                          },
                        );
                      },
                      child: _buildImage(item.url ?? ''),
                    )
                ],
              )),
          Positioned(
            right: controller.horizontalPadding.right,
            bottom: 12.w,
            width: 50.w,
            height: 20.w,
            child: _buildPageViewIndicator(),
          )
        ],
      ),
    );
  }
}
