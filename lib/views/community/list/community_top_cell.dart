import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../components/circle_image.dart';
import '../../../event_bus/event_bus.dart';
import '../../../event_bus/events/events.dart';
import '../../../generate/app_image_path.dart';
import '../../../http/api/api.dart';
import '../../../model/community/community_model.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';

class CommunityTopCell extends StatefulWidget {
  const CommunityTopCell({
    super.key,
    required this.model,
    required this.isNeedNotify,
  });

  final CommunityModel model;

  final bool isNeedNotify; // 主要用关注的时候，发通知，告知动态列表和用户中心的header更新关注按钮的状态

  @override
  State createState() => _CommunityTopCellState();
}

class _CommunityTopCellState extends State<CommunityTopCell> {
  Future communityAttention(int toUserId, bool isAttention) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (resp) {
      setState(() {
        widget.model.isAttention = !isAttention;
      });
      if (widget.isNeedNotify) {
        EventBusInst.fire(FollowEvent(toUserId, !isAttention));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              widget.model.logo ?? '',
              size: 44.w,
            ).onOpaqueTap(() {
              Get.toUserDetail(userId: widget.model.userId ?? 0);
            }),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      widget.model.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.color_333333,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: <Widget>[
                    Text(
                      Utils.dateAgo(widget.model.checkAt ?? ''),
                      style: TextStyle(
                        color: COLOR.color_666666,
                        fontSize: 11.w,
                      ),
                    ).marginOnly(right: 5.w),
                  ],
                ).marginOnly(top: 4.w),
              ],
            ).marginOnly(left: 10.w),
          ],
        ),
        Container(
          width: 62.w,
          height: 28.w,
          decoration: BoxDecoration(
              color: widget.model.isAttention == true
                  ? COLOR.color_999999.withOpacity(0.1)
                  : COLOR.color_CF5140,
              borderRadius: BorderRadius.circular(20.r)),
          alignment: Alignment.center,
          child: Text(
            widget.model.isAttention == true ? '已关注' : '关注',
            style: TextStyle(
                color: widget.model.isAttention == true
                    ? COLOR.color_999999
                    : COLOR.white,
                fontSize: 12.w,
                height: 1),
          ),
        ).onOpaqueTap(() {
          communityAttention(
              widget.model.userId ?? 0, widget.model.isAttention ?? false);
        }),
      ],
    );
  }
}
