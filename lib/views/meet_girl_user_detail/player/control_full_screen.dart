import 'package:flutter/material.dart';
import 'package:media_kit_video/media_kit_video.dart';

class ControlFullScreen extends StatefulWidget {
  const ControlFullScreen({super.key});

  @override
  State<ControlFullScreen> createState() => _ControlFullScreenState();
}

class _ControlFullScreenState extends State<ControlFullScreen> {
  @override
  Widget build(BuildContext context) {
    return isFullscreen(context)
        ? MaterialFullscreenButton(
            icon: Image.asset(
            '',
            width: 24,
            height: 24,
          ))
        : MaterialFullscreenButton(
            icon: Image.asset(
            '',
            width: 24,
            height: 24,
          ));
  }
}
