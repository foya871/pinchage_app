/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:55:58
 * @LastEditTime: 2025-03-11 18:53:23
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /pinchage_app/lib/views/player/video_play_page.dart
 */
import 'dart:async';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'package:pinchage_app/views/player/views/play_intro_view.dart';
import 'package:pinchage_app/views/player/views/timer_ad.dart';
import 'views/av_player_loading.dart';
import 'views/media_kit_custom_controls.dart' as custom;
import 'views/stop_ad.dart';

class VideoPlayPage extends GetView<VideoPlayController> {
  const VideoPlayPage({super.key});

  _buildPlayer(BuildContext context) {
    if (!controller.playerInitialized.value) return const AvPlayerLoading();
    final videoH = VideoPlayController.videoH;
    const themColor = COLOR.themeSelectedColor;
    final key = Key('${controller.video.value.videoId ?? 0}');
    const themeData = MaterialVideoControlsThemeData(
      seekBarPositionColor: themColor,
      seekBarThumbColor: themColor,
      seekBarAlignment: Alignment.center,
    );
    final controls = MaterialVideoControlsTheme(
      normal: themeData,
      fullscreen: themeData,
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );

    final h = MediaQuery.of(context).size.height;
    return Video(
      width: double.infinity,
      height: isFullscreen(context) ? h : VideoPlayController.videoH,
      key: key,
      controller: controller.playerVC!,
      controls: (videoState) => controls,
      onEnterFullscreen: () async {
        _autoplayAction(context);
      },
      onExitFullscreen: () async {
        _autoplayAction(context);
      },
    );
  }

  void _visibleAction(VisibilityInfo info) {
    if (info.visibleFraction == 1) {
    } else if (info.visibleFraction == 0.0) {
      /// push了或者销毁了
      final isLive = Get.isRegistered<VideoPlayController>() ||
          Get.isPrepared<VideoPlayController>();
      if (isLive) {
        ///暂停
        final _ = Get.find<VideoPlayController>();
        _.player?.pause();
      }
    }
  }

  ///顶部播放器
  _buildPlayBox(BuildContext context) {
    return SizedBox(
      height: VideoPlayController.videoH,
      child: Stack(
        children: [
          //播放器
          _buildPlayer(context),
          //倒计时广告
          TimerAd(vc: controller),
          //暂停广告
          StopAd(vc: controller),
          //权限广告
          // PermissionView(vc: controller),
          //VIP遮盖
          // VipPermissionView(vc: controller),
        ],
      ),
    );
  }

  Widget _buildItem(
      {required String title, required String icon, VoidCallback? onTap}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(icon, width: 16.w, height: 16.w),
        5.horizontalSpace,
        TextView(
          text: title,
          color: const Color(0xff8e8e93),
          fontSize: 13.w,
        )
      ],
    ).onTap(onTap);
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key('video-player'),
      onVisibilityChanged: _visibleAction,
      child: SafeArea(
        bottom: false,
        child: Scaffold(
          backgroundColor: COLOR.scaffoldBg,
          body: controller.obx(
            (_) {
              return Center(
                child: Column(
                  children: [
                    _buildPlayBox(context),
                    Expanded(child: PlayIntroView(vc: controller)),
                  ],
                ),
              );
            },
            onLoading: const AvPlayerLoading(),
          ),
        ),
      ),
    );
  }

  ///web下全屏后自动播放
  void _autoplayAction(BuildContext context) {
    Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        controller.player?.play();
        timer.cancel();
      },
    );
  }
}
