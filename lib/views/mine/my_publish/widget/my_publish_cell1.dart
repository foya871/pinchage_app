import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';

import '../../../../components/image_view.dart';
import '../../../../components/text_view.dart' show TextView;
import '../../../../generate/app_image_path.dart' show AppImagePath;
import '../../../../model/community/meet_user_model.dart' show MeetUserModel;
import '../../../../utils/color.dart' show COLOR;

class MyPublishCell1 extends StatelessWidget {
  MeetUserModel? model;

  MyPublishCell1({super.key, this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180.w,
      height: 280.w,
      decoration: BoxDecoration(
        color: COLOR.hexColor("fffcf9"),
        border: Border.all(color: COLOR.hexColor("f2e9e1")),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(6.w),
          topRight: Radius.circular(6.w),
          bottomLeft: Radius.circular(12.w),
          bottomRight: Radius.circular(12.w),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Stack(
                children: [
                  ImageView(
                    src: model?.logo ?? "",
                    width: 180.w,
                    height: 212.w,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(6.w),
                      topRight: Radius.circular(6.w),
                    ),
                  ),
                  if (model?.videoCert == true)
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 0,
                      height: 212.w,
                      child: Container(
                        alignment: Alignment.center,
                        child: ImageView(
                          src: AppImagePath.discovery_other_play,
                          width: 30.w,
                          height: 30.w,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                ],
              ),
              Positioned(
                  left: 6.w,
                  bottom: 9.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    height: 16.w,
                    decoration: BoxDecoration(
                      color: COLOR.hexColor("f75444"),
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                    child: TextView(
                      text: "${model?.lockNum}人聊过",
                      style: TextStyle(fontSize: 10.w, color: COLOR.white),
                    ),
                  )),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                model?.nickName ?? "",
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 13.w,
                    color: COLOR.color_333333,
                    fontWeight: FontWeight.w500),
              ),
              TextView(
                text:
                    '年龄${model?.age ?? ''} 身高${model?.heightNum ?? ''}cm ${model?.bust ?? ''}罩杯',
                style: TextStyle(fontSize: 10.w, color: COLOR.color_666666),
              ).marginOnly(top: 3.w, bottom: 3.w),
              TextView(
                text: "#御姐诱惑",
                style: TextStyle(fontSize: 10.w, color: COLOR.color_c74e42),
              ),
            ],
          ).marginOnly(top: 7.w, left: 6.w, right: 6.w),
        ],
      ),
    );
  }
}
