import 'dart:convert' show jsonDecode;

import 'package:date_format/date_format.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/zim/im_message_helper.dart';

import '../../../../components/image_view.dart' show ImageView;
import '../../../../generate/app_image_path.dart' show AppImagePath;
import '../../../../http/api/api.dart';
import '../../../../http/service/api_service.dart';
import '../../../../model/meet/meet_user_detail_model.dart';
import '../../../../utils/color.dart' show COLOR;
import '../../../../utils/logger.dart';
import '../../../../zim/im_message_model.dart' show IMMessageModel;
import 'package:pinchage_app/zim/im_ext.dart';

import 'message_detail_controller.dart' show MessageDetailPageController;

class ShowGirlItemWidget extends StatefulWidget {
  IMMessageModel msg;
  bool isBottom;
  bool isShowTime;

  ShowGirlItemWidget(this.msg, this.isBottom, this.isShowTime, {super.key});

  @override
  State<StatefulWidget> createState() {
    return ShowGirlItemWidgetState();
  }
}

class ShowGirlItemWidgetState extends State<ShowGirlItemWidget> {
  MeetUserDetailModel? model;

  MessageDetailPageController controller =
      Get.find<MessageDetailPageController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // getMeetingDetail(widget.msg.fromId??0);
  }

  /// 获取楼风详情，用于发送卡片消息
  getMeetingDetail(int meetingId) async {
    // String? meetingId = "66007";
    logger.d("Get.arguments =meetingId  ${meetingId}");
    if (meetingId != 0) {
      logger.d("meetingId = $meetingId");
      try {
        final result = await httpInstance.get(
          url: 'meet/user/dtl',
          queryMap: {"meetUserId": meetingId},
        );

        MeetUserDetailModel model = MeetUserDetailModel.fromMap(result);
        logger.d("meetingId =model   ${model.toJson()}");
        // sendMessage(
        //     contentType: MsgContentType.card,
        //     meetingModel: IMContentModel(
        //         logo: model.logo,
        //         nickName: model.nickName,
        //         price: model.price.toString(),
        //         userId: model.meetUserId,
        //         userType: 3,
        //         unlockGold: model.unlockGold,
        //         unlock: model.isUnlock,
        //         monthPrice: model.monthPrice.toString()));
      } catch (e) {
        debugPrint('getTeaStickersDetail error: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    String url = jsonDecode(widget.msg.msgContent ?? "")["logo"];
    String nickName = jsonDecode(widget.msg.msgContent ?? "")["nickName"];
    String bottomContent =
        "${jsonDecode(widget.msg.msgContent ?? "")["bottomContent"]}";
    String unlockGold =
        "${jsonDecode(widget.msg.msgContent ?? "")["unlockGold"]}";

    String monthPrice =
        "${jsonDecode(widget.msg.msgContent ?? "0")["monthPrice"] ?? "0"}" ==
                "null"
            ? "0"
            : "${jsonDecode(widget.msg.msgContent ?? "0")["monthPrice"] ?? "0"}";
    Get.log("==========>msg  ${widget.msg.toJson()}");

    // var model = ImMessageHelper.transContent(  widget.msg.msgContent??"");
    // model.nightPrice;
    return Container(
      child: Column(
        children: [
          if (widget.isShowTime)
            Padding(
              padding: EdgeInsets.only(bottom: 10.w),
              child: Text(widget.msg.showTime,
                  style: TextStyle(fontSize: 13.w, color: COLOR.color_9f9f9f)),
            ),
          Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
              child: Row(
                  mainAxisAlignment: widget.msg.isMe
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!widget.msg.isMe)
                      ImageView(
                        src: controller.avatar.value,
                        height: 40.w,
                        width: 40.w,
                        borderRadius: BorderRadius.circular(20.w),
                        defaultPlace: AppImagePath.app_default_avatar,
                      ).onOpaqueTap(() => controller.toUserDetail()),
                    if (!widget.msg.isMe) 4.horizontalSpace,
                    Container(
                      decoration: BoxDecoration(
                        color: COLOR.white,
                        border: Border.all(color: const Color(0xFFf3eeea)),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12.w),
                          topRight: Radius.circular(12.w),
                          bottomLeft: Radius.circular(10.w),
                          bottomRight: Radius.circular(10.w),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: (!(widget.msg.isMe))
                            ? CrossAxisAlignment.start
                            : CrossAxisAlignment.end,
                        children: [
                          ImageView(
                            src: url,
                            width: 200.w,
                            height: 223.w,
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(12.w),
                                topLeft: Radius.circular(12.w)),
                            fit: BoxFit.fitWidth,
                          ).onOpaqueTap(() {}),
                          Container(
                            width: 200.w,
                            padding: EdgeInsets.symmetric(horizontal: 7.w),
                            child: Column(
                              crossAxisAlignment: ((widget.msg.isMe))
                                  ? CrossAxisAlignment.start
                                  : CrossAxisAlignment.end,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "￥${unlockGold}",
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Color(0xFFc74e42),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      "预约金",
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: Color(0xFFc74e42),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Container(
                                      width: 160.w,
                                      child: Text(
                                        nickName ?? "",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                Text(
                                  "${bottomContent}",
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Color(0xFF4f3c3c),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.msg.isMe)
                      ImageView(
                        src: controller.user.user.logo ?? "",
                        height: 40.w,
                        width: 40.w,
                        borderRadius: BorderRadius.circular(20.w),
                        defaultPlace: AppImagePath.app_default_avatar,
                      ),
                  ])),
          if (widget.isBottom)
            SizedBox(
              height: 30.w,
            ),
        ],
      ),
    );
  }
}
