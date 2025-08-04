/*
 * @Author: wangdazhuang
 * @Date: 2025-03-08 16:49:15
 * @LastEditTime: 2025-03-14 10:28:41
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /dou_yin_jie_mi_app/lib/views/video_play/widgets/player_loading.dart
 */
import 'package:flutter/material.dart';
import 'package:pinchage_app/generate/app_image_path.dart';

class PlayerLoading extends StatelessWidget {
  const PlayerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        AppImagePath.player_loading,
        width: 90,
        height: 90,
      ),
    );
  }
}
