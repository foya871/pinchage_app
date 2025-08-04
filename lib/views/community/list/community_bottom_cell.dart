import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../generate/app_image_path.dart';
import '../../../http/api/api.dart';
import '../../../model/community/community_model.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';

class CommunityBottomCell extends StatefulWidget {
  CommunityBottomCell({
    super.key,
    required this.model,
    required this.isShowTopic,
  });

  final CommunityModel model;
  bool isShowTopic; // 是否显示底部专题数据

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  Future communityPraise(int dynamicId, bool isLike) async {
    final result = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (result) {
      setState(() {
        if (isLike == true) {
          widget.model.fakeLikes = (widget.model.fakeLikes! - 1);
        } else {
          widget.model.fakeLikes = (widget.model.fakeLikes! + 1);
        }
        widget.model.isLike = !isLike;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: <Widget>[
        (widget.model.topic != null && widget.isShowTopic)
            ? Flexible(
                child: SizedBox(
                width: 100.w,
                child: Text(
                  '#${widget.model.topic!.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: COLOR.color_CF5140,
                    fontSize: 13.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).onOpaqueTap(() {
                  Get.toTopicDetail(topic: widget.model.topic!.name ?? "");
                }),
              ))
            : const SizedBox.shrink(),
        Flexible(
            child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              AppImagePath.community_icon_browse,
              width: 20.w,
              height: 20.w,
            ),
            Text(
              Utils.numFmt(widget.model.fakeWatchTimes ?? 0),
              style: TextStyle(
                color: COLOR.color_666666,
                fontSize: 13.sp,
              ),
            ).marginOnly(left: 3.w),
          ],
        )),
        Flexible(
            child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              widget.model.isLike == true
                  ? AppImagePath.player_fav_y
                  : AppImagePath.player_fav,
              width: 20.w,
              height: 20.w,
            ),
            Text(
              Utils.numFmt(widget.model.fakeLikes ?? 0),
              style: TextStyle(
                color: COLOR.color_666666,
                fontSize: 12.sp,
              ),
            ).marginOnly(left: 3.w),
          ],
        ).onOpaqueTap(() {
          communityPraise(
              widget.model.dynamicId ?? 0, widget.model.isLike ?? false);
        })),
        Flexible(
            child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.asset(
              AppImagePath.community_comment,
              width: 20.w,
              height: 20.w,
            ),
            Text(
              Utils.numFmt(widget.model.commentNum ?? 0),
              style: TextStyle(
                color: COLOR.color_666666,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 3.w),
          ],
        ).marginOnly(left: 20.w))
      ],
    );
  }
}
