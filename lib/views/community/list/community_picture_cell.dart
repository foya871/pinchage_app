import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../components/diolog/dialog.dart';
import '../../../components/image_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/community/community_model.dart';
import '../../../model/community/community_video_model.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';

// ignore: must_be_immutable
class CommunityPictureCell extends StatelessWidget {
  CommunityPictureCell({
    super.key,
    required this.model,
    this.canBrowsePic = false,
    this.callback,
  });

  final CommunityModel model;
  final bool canBrowsePic;
  var pictures = <String>[].obs;

  VoidCallback? callback;

  // var showImages = <String>[];
  var video = CommunityVideoModel.fromJson({});
  var hasVideo = false;

  void setPicture() {
    pictures.assignAll(model.images ?? []);
    if (model.video != null) {
      hasVideo = true;
      video = model.video!;
      pictures.add(video.coverImg ?? '');
      // showImages.add(video.coverImg ?? '');
    }
  }

  void _jump2VideoPlay() {
    if (canBrowsePic) {
      if (model.canWatch == false) {
        showAlertDialog(
          Get.context!,
          title: "提示",
          message: model.reasonType == 1
              ? "会员用户可以查看帖子视频"
              : '${model.price ?? 0}金币购买可以查看帖子视频',
          leftText: '取消',
          rightText: model.reasonType == 1 ? "充值会员" : "立即购买",
          onRightButton: () => callback?.call(),
        );
        return;
      }
      Get.toVideoBoxByURL(url: video.playPath);
    } else {
      Get.toCommunityDetail(dynamicId: model.dynamicId ?? 0);
    }
  }

  void _jumpToPic({int? currentIndex}) {
    if (canBrowsePic) {
      if (model.canWatch == false) {
        showAlertDialog(
          Get.context!,
          title: "提示",
          message: model.reasonType == 1
              ? "需要购买VIP才可以查看帖子视频"
              : '${model.price ?? 0}金币购买可以查看帖子视频',
          leftText: '取消',
          rightText: model.reasonType == 1 ? "充值会员" : "立即购买",
          onRightButton: () => Get.toVip(),
        );
        return;
      }
      Get.toImageViewer(pictures, currentIndex: currentIndex ?? 0);
    } else {
      Get.toCommunityDetail(dynamicId: model.dynamicId ?? 0);
    }
  }

  double get _videoAsp {
    var w = video.width ?? 0.0;
    if (w == 0) w = 16.0;
    var h = video.height ?? 0.0;
    if (h == 0) h = 9.0;
    return w / h;
  }

  Widget _buildPlayBtn(double width) {
    return Center(
      child: Image.asset(
        AppImagePath.community_video_play,
        width: width,
        height: width,
      ),
    );
  }

  Widget _buildVideoduration() {
    return Positioned(
      right: 9.w,
      bottom: 8.w,
      child: Container(
        height: 21.w,
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(12.w),
        ),
        child: Text(
          Utils.secondsToTime(video.playTime ?? 0),
          style: TextStyle(
            color: COLOR.white,
            fontSize: 11.w,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    setPicture();
    if (pictures.isEmpty) return const SizedBox.shrink();
    if (pictures.length == 1) {
      ///1张
      final img = pictures.first;
      var h = (Get.width - 14.w * 2) / _videoAsp;

      ///限制一哈最大高度？？？？
      if (h > 200.w) h = 200.w;
      if (hasVideo) {
        ///视频
        return Container(
          width: double.infinity,
          height: h,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.w)),
          child: Stack(
            children: [
              Positioned.fill(
                child: ImageView(
                  src: img,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(5.w),
                ),
              ),
              _buildPlayBtn(36.w),
              _buildVideoduration(),
            ],
          ),
        ).baseMarginHorizontal.marginTop(10.w).onTap(_jump2VideoPlay);
      }

      ///只有一张图片的情况
      return ImageView(
        src: img,
        width: double.infinity,
        height: 180.w,
        borderRadius: BorderRadius.circular(5.w),
      ).baseMarginHorizontal.marginTop(10.w).onTap(_jumpToPic);
    }
    double width = (Get.width - 32.w- 12.w) / 3;
    return Wrap(
            spacing: 6.w,
            runSpacing: 6.w,
            children: pictures.asMap().entries.mapIndexed((index, e) {
              return SizedBox(
                width: width,
                height: width,
                child: Stack(
                  children: <Widget>[
                    ImageView(
                        src: e.value,
                        width: width,
                        height: width,
                        borderRadius: BorderRadius.circular(5.w)),
                    if (index == pictures.length - 1 && hasVideo)
                      _buildPlayBtn(30.w),
                  ],
                ),
              ).onOpaqueTap(() {
                if (index == pictures.length - 1 && hasVideo) {
                  _jump2VideoPlay();
                } else {
                  _jumpToPic(currentIndex: index);
                }
              });
            }).toList())
        .marginOnly(left: 16.w, right: 16.w, top: 10.w);
  }
}
