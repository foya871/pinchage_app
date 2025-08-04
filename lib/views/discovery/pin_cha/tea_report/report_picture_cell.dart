import 'package:downloadsfolder/downloadsfolder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:get/get.dart';

/// CommunityPictureCell tiktok
class ReportPictureCell extends StatelessWidget {
  final List<String> pictures;
  var hasVideo = false;

  ReportPictureCell({super.key, required this.pictures});

//   void setPictures() {
//     pictures.add('a');
//     pictures.add('b');
//     pictures.add('c');
//   }

  @override
  Widget build(BuildContext context) {
    // setPictures();
    return pictures.isEmpty
        ? const SizedBox.shrink()
        : Wrap(
            spacing: 7.7.w,
            runSpacing: 7.7.h,
            children: pictures.map((e) {
              return ImageView(
                      src: e,
                      width: 80.w,
                      height: 80.w,
                      borderRadius: BorderRadius.circular(8.w))
                  .onOpaqueTap(() {
                Get.toImageViewer(pictures);
              });
            }).toList(),
          ).marginTop(10.w);
  }
}
