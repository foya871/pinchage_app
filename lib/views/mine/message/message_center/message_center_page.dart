import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/zim/im_ext.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../components/image_view.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/text_view.dart' show TextView;
import '../../../../generate/app_image_path.dart';
import '../../../../utils/color.dart';
import '../../../../zim/im_conversation_model.dart';
import 'message_center_page_controller.dart';

class MessageCenterPage extends GetView<MessageCenterPageController> {
  const MessageCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key("MessageCenterPage"),
      onVisibilityChanged: (VisibilityInfo info) {
        var isShow = info.visibleFraction == 1;
        if (isShow) {
          controller.onShow();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: _titleView(),
        ),
        body: _buildBodyView(),
      ),
    );
  }

  _titleView() {
    return Text("消息", style: TextStyle(color: COLOR.black, fontSize: 18.w));
  }

  ///没有bug的情况下是不会有这个页面的，默认会获取到机器人会话
  _buildNoData() {
    return const NoData();
  }

  /// 顶部操作View
  _topOperateView() {
    List<String> titleList = ["粉丝", "收藏", "评价", "公告"];
    List<String> iconList = [
      AppImagePath.mine_mine_collect_icon1,
      AppImagePath.mine_mine_collect_icon2,
      AppImagePath.mine_mine_collect_icon3,
      AppImagePath.mine_mine_collect_icon4,
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 6.w),
      decoration: BoxDecoration(),
      child: Obx(() {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(titleList.length, (index) {
            int value = 0;
            switch (index) {
              case 0:
                value = controller.noticeService.sysNoticeNum.value;
                break;
              case 1:
                value = controller.noticeService.commentNoticeNum.value;
                break;
              case 2:
                value = controller.noticeService.praisedNoticeNum.value;
                break;
            }
            return Column(
              children: [
                15.verticalSpace,
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Image.asset(iconList[index], width: 55.w, height: 55.w),
                    if (value > 0)
                      Positioned(
                          top: -9.w,
                          right: -9.w,
                          child: Container(
                            alignment: Alignment.center,
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            constraints: BoxConstraints(
                              minWidth: 18.w,
                            ),
                            decoration: BoxDecoration(
                              color: COLOR.color_FF4a78,
                              borderRadius: BorderRadius.circular(9.w),
                            ),
                            height: 18.w,
                            child: Text(
                              "$value",
                              style: TextStyle(
                                  color: Colors.white, fontSize: 12.w),
                            ),
                          )),
                  ],
                ),
                5.verticalSpace,
                Text(titleList[index],
                    style:
                        TextStyle(color: COLOR.color_111316, fontSize: 14.w)),
                15.verticalSpace,
              ],
            ).onOpaqueTap(() {
              if (index == 0) {
                controller.onClick("粉丝");
              } else if (index == 1) {
                controller.onClick("收藏");
              } else if (index == 2) {
                controller.onClick("评价");
              } else if (index == 3) {
                controller.onClick("公告");
              }
            });
          }),
        );
      }),
    );
  }

  _buildBodyView() {
    return Obx(() => Column(
          children: [
            if (controller.isShowNoNetwork.value) buildTips(),
            _topOperateView(),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 12.w),
              child: Divider(
                color: COLOR.color_999999.withAlpha(50),
                height: 0.1,
              ),
            ),
            SizedBox(height: 12.w),
            _buildTopItem("在线客服", "有什么问题您跟我说哦，我马上来帮您～"),
            24.verticalSpaceFromWidth,
            _buildTopItem("官方投诉", "你的申诉结果已经…"),
            24.verticalSpace,
            Container(
              margin: EdgeInsets.symmetric(horizontal: 12.w),
              child: Divider(
                color: COLOR.color_999999.withAlpha(50),
                height: 0.1,
              ),
            ),
            SizedBox(height: 12.w),
            if (controller.isShowNoNetwork.value)
              Expanded(
                child: Obx(() {
                  final conversations = controller.conversationList;
                  if (conversations.isEmpty) {
                    return _buildNoData();
                  }
                  return ListView.builder(
                    itemCount: conversations.length,
                    itemBuilder: (context, index) {
                      final msg = conversations[index];
                      return _buildItem(msg, index);
                    },
                  );
                }),
              ),
          ],
        ));
  }

  _buildTopItem(String title, String subTitle) {
    return Row(
      children: [
        SizedBox(width: 18.w),
        Image.asset(AppImagePath.mine_mine_collect_icon5,
            width: 44.w, height: 44.w),
        SizedBox(width: 8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                  text: title,
                  color: COLOR.color_333333,
                  fontSize: 13.w),
              TextView(
                  text: subTitle,
                  color: COLOR.color_999999,
                  fontSize: 12.w),
            ],
          ),
        ),
        SizedBox(width: 32.w),
      ],
    ).onTap(() {
      controller.onClick(title);
    });
  }

  _buildItem(IMConversationModel conversation, int index) {
    return GestureDetector(
      onTap: () => controller.toDetail(conversation.conversationId ?? 0),
      child: Padding(
        padding: EdgeInsets.only(left: 18.w,top: 12,bottom: 12),
        child: Slidable(
          key: ValueKey(index),
          endActionPane: ActionPane(
            motion: const DrawerMotion(),
            children: [
              CustomSlidableAction(
                child: Text(
                  "删除",
                  style: TextStyle(color: Colors.white),
                ),
                onPressed: (context) {
                  controller.deleteConversationAtIndex(index);
                },
                backgroundColor: Color(0xFFc74e42),
                foregroundColor: COLOR.white,
              ),
            ],
          ),
          child: Row(
            children: [
              ImageView(
                src: conversation.avatar ?? "",
                height: 44.w,
                width: 44.w,
                borderRadius: BorderRadius.circular(17.w),
                defaultPlace: AppImagePath.app_default_avatar,
              ),
              8.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      conversation.title ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14.w, color: COLOR.black),
                    ),
                    Text(
                      conversation.listShow ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          TextStyle(fontSize: 12.sp, color: COLOR.color_8e8e93),
                    )
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    conversation.showTime,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        TextStyle(fontSize: 11.sp, color: COLOR.color_8e8e93),
                  ),
                  if ((conversation.unreadCount ?? 0) > 0)
                    Container(
                      constraints: BoxConstraints(
                        minWidth: 16.w,
                        minHeight: 16.w,
                      ),
                      decoration: BoxDecoration(
                          color: COLOR.color_FF4a78,
                          borderRadius: BorderRadius.circular(16.w)),
                      child: Center(
                        child: Text(
                          conversation.unreadCount.toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 11.sp, color: COLOR.white),
                        ),
                      ),
                    )
                ],
              ),
              8.horizontalSpace,
            ],
          ),
        ),
      ),
    );
  }

  buildTips() {
    return Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        width: 249.w,
        height: 36.w,
        decoration: BoxDecoration(
            color: Color(0xFFc74e42).withOpacity(0.1),
            borderRadius: BorderRadius.all(Radius.circular(36.w))),
        child: Row(
          children: [
            ImageView(
              src: AppImagePath.mine_mine_tips,
              width: 18.w,
              height: 18.w,
            ),
            12.horizontalSpace,
            Text(
              "当前没有网络，通讯已经断开",
              style: TextStyle(color: Color(0xFFc74e42), fontSize: 12.sp),
            )
          ],
        ),
      ),
    );
  }

  buildEmpty() {
    return Column(
      children: [
        80.verticalSpace,
        ImageView(
          src: AppImagePath.mine_mine_reconnect,
          width: 184,
          height: 116.w,
        ),
        Text(
          "当前网络出现问题",
          style: TextStyle(fontSize: 16.sp, color: Color(0xFF999999)),
        ),
        31.verticalSpace,
        Container(
          width: 100.w,
          height: 36.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: Color(0xFFC74E42),
              borderRadius: BorderRadius.all(Radius.circular(36.w))),
          child: Text(
            "重新连接",
            style: TextStyle(fontSize: 16.sp, color: Colors.white),
          ),
        )
      ],
    );
  }
}
