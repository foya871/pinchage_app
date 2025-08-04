import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
// import 'package:flutter_template/components/video_player_controls/src/rate.dart';
// import 'package:flutter_template/components/video_player_controls/src/seed_speed.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:pinchage_app/utils/utils.dart';

import 'control_duration.dart';
// import 'control_full_screen.dart';
import 'control_position.dart';
import 'player_controller.dart';
import 'player_loading.dart';
// import 'seed_speed.dart';

class VideoPlayer extends StatefulWidget {
  const VideoPlayer({
    super.key,
    required this.videoUrl,
    required this.videoId,
    required this.width,
    required this.height,
    required this.controllerTag,
    this.fit = BoxFit.scaleDown,
  });
  final String videoUrl;
  final int videoId;
  final num width;
  final num height;
  final BoxFit fit;
  final String controllerTag;

  @override
  State<VideoPlayer> createState() => _VideoPlayerState();
}

class _VideoPlayerState extends State<VideoPlayer> {
  late final PlayerController controller;

  @override
  void initState() {
    controller = Get.find(tag: widget.controllerTag);

    if (widget.videoUrl.isNotEmpty) {
      controller.openVideo(widget.videoUrl);
    }
    super.initState();
    // widget.controller.initPlayer(widget.videoUrl);
  }

  List<Widget> _buildBottomButtonBar() {
    return [
      ControlPosition(tag: widget.controllerTag),
      Expanded(
        child: SizedBox(
          height: 36,
          child: MaterialSeekBar(
            onSeekStart: () {},
            onSeekEnd: () {},
          ),
        ),
      ),
      ControlDuration(tag: widget.controllerTag),
      // const ControlFullScreen(),
    ];
  }

  // List<Widget> _buildTopButtonBar() {
  //   return [const PlayerBackButton()];
  // }

  @override
  Widget build(BuildContext context) {
    MaterialVideoControlsThemeData themeData = MaterialVideoControlsThemeData(
      displaySeekBar: false,
      seekOnDoubleTap: true,
      volumeGesture: true,
      brightnessGesture: true,
      seekGesture: true,
      visibleOnMount: true,
      controlsHoverDuration: const Duration(seconds: 5),
      seekBarMargin: EdgeInsets.only(left: 12.w, right: 12.w),
      buttonBarHeight: 36,
      topButtonBarMargin: EdgeInsets.only(left: 2.w, right: 12.w),
      // topButtonBar: _buildTopButtonBar(),
      bottomButtonBar: _buildBottomButtonBar(),
      seekBarAlignment: Alignment.center,
    );
    return GetBuilder<PlayerController>(
      tag: widget.controllerTag,
      init: controller,
      builder: (_) {
        if (_.playerController != null) {
          return MaterialVideoControlsTheme(
            normal: themeData,
            fullscreen: themeData,
            child: Video(
              aspectRatio: widget.width / widget.height,
              // fit: widget.fit,
              fit: BoxFit.scaleDown,
              controller: _.playerController!,
            ),
          );
        }
        return const Center(child: PlayerLoading());
      },
    );
  }

  @override
  void didUpdateWidget(covariant VideoPlayer oldWidget) {
    debugPrint("didUpdateWidget oldWidget.videoUrl ${oldWidget.videoUrl}");
    debugPrint("didUpdateWidget widget.videoUrl ${widget.videoUrl}");
    debugPrint("didUpdateWidget oldWidget.videoId ${oldWidget.videoId}");
    debugPrint("didUpdateWidget widget.videoId ${widget.videoId}");
    debugPrint("didUpdateWidget oldWidget.width ${oldWidget.width}");
    debugPrint("didUpdateWidget widget.width ${widget.width}");
    debugPrint("didUpdateWidget oldWidget.height ${oldWidget.height}");
    debugPrint("didUpdateWidget widget.height ${widget.height}");
    debugPrint("didUpdateWidget oldWidget.fit ${oldWidget.fit}");
    debugPrint("didUpdateWidget widget.fit ${widget.fit}");

    if (oldWidget.videoUrl != widget.videoUrl && widget.videoUrl.isNotEmpty) {
      controller.changeVideo(widget.videoUrl);
    }

    super.didUpdateWidget(oldWidget);
  }
}

class PlayerSliverPersistentHeaderDelegate
    extends SliverPersistentHeaderDelegate {
  Widget player;
  double maxExtentHeight;
  double minExtentHeight;

  PlayerSliverPersistentHeaderDelegate({
    required this.player,
    required this.maxExtentHeight,
    required this.minExtentHeight,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: player);
  }

  @override
  double get maxExtent => maxExtentHeight;

  @override
  double get minExtent => minExtentHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }
}
