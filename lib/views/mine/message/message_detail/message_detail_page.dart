import 'dart:convert';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_ce/hive.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/message/message_detail/show_gril_item_widget.dart';
import 'package:pinchage_app/zim/im_ext.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../components/image_view.dart';
import '../../../../components/popups/buy_fail_dialog.dart' show BuyFailDialog;
import '../../../../generate/app_image_path.dart';
import '../../../../services/user_service.dart' show UserService;
import '../../../../utils/color.dart';
import '../../../../zim/im_enum.dart';
import '../../../../zim/im_message_model.dart';
import 'message_detail_controller.dart';

class MessageDetailPage extends GetView<MessageDetailPageController> {
  const MessageDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: const Key("MessageDetailPage"),
      onVisibilityChanged: (VisibilityInfo info) {
        var isShow = info.visibleFraction * 100 == 100;
        if (isShow) {
          controller.onShow();
        }
      },
      child: Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: COLOR.white,
          appBar: AppBar(
            title: Obx(() {
              return Text(controller.title.value);
            }),
            actions: [
              // _focusButton(),
              // _moreButton(),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                _buildHeadWidget(),
                Expanded(
                  child: Stack(
                    children: [
                      Listener(
                        onPointerMove: (_) => FocusScope.of(context).unfocus(),
                        onPointerDown: (_) => FocusScope.of(context).unfocus(),
                        child: AnimatedList(
                          key: controller.listKey,
                          controller: controller.scrollController,
                          initialItemCount: controller.messageList.length,
                          itemBuilder: (context, index, animation) {
                            final currentMessage =
                                controller.messageList[index];
                            final previousMessage = index > 0
                                ? controller.messageList[index - 1]
                                : null;
                            final isBottom =
                                index == controller.messageList.length - 1;

                            final isShowTime = previousMessage == null ||
                                ((currentMessage.msgDate ?? 0) -
                                        (previousMessage.msgDate ?? 0)) >
                                    ImConst.INTERVAL_TIME;

                            return SlideTransition(
                                position: Tween<Offset>(
                                  begin: Offset(
                                      currentMessage.isMe ? 1.0 : -1.0, 0.0),
                                  end: Offset.zero,
                                ).animate(CurvedAnimation(
                                    parent: animation, curve: Curves.easeOut)),
                                child: _buildItem(
                                    currentMessage, isBottom, isShowTime));
                          },
                        ),
                      ),
                      // _openVipView(),
                    ],
                  ),
                ),
                KeyboardVisibilityBuilder(builder: (context, visible) {
                  if (visible) {
                    Future<void>.delayed(const Duration(milliseconds: 300),
                        () => controller.scrollToBottom());
                  }
                  return const SizedBox();
                }),
                _bottomView(context),
              ],
            ),
          )),
    );
  }

  Widget _bottomView(BuildContext context) {
    return Obx(() => Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.w),
          margin: EdgeInsets.symmetric(vertical: 8.w),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ImageView(
                    src: AppImagePath.mine_mine_wallet_icon,
                    width: 36.w,
                    height: 36.w,
                  ).onOpaqueTap(() {
                    controller.setShowBottomAppoint();
                    final userService = Get.find<UserService>();
                    final goldOk = userService.checkGold(1000);
                    if (!goldOk) {
                      BuyFailDialog().show();
                      return;
                    }
                  }),
                  ImageView(
                    src: AppImagePath.mine_mine_wallet_icon2,
                    width: 36.w,
                    height: 36.w,
                  ).onOpaqueTap(() {
                    showPicker();
                  }),
                  Container(
                    width: 182.w,
                    height: 36.w,
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: COLOR.color_f3f5f8,
                        borderRadius: BorderRadius.circular(18.w)),
                    child: TextField(
                      style: TextStyle(
                        color: COLOR.black,
                        fontSize: 13.w,
                        fontWeight: FontWeight.normal,
                      ),
                      controller: controller.inputController,
                      keyboardType: TextInputType.multiline,
                      maxLines: null,
                      // 允许自动换行
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                        border: InputBorder.none,
                        hintText: controller.inputText,
                        hintStyle: TextStyle(
                          color: COLOR.color_9B9B9B,
                          fontSize: 13.w,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      FocusScope.of(context).unfocus(); // 发送后收起键盘
                      controller.sendMessage();
                    },
                    child: Container(
                      width: 64.w,
                      height: 36.w,
                      decoration: BoxDecoration(
                          color: COLOR.color_c74e42,
                          borderRadius: BorderRadius.circular(23.w)),
                      alignment: Alignment.center,
                      child: TextView(
                        text: "发送",
                        fontSize: 14.w,
                        color: COLOR.white,
                      ),
                    ),
                  )
                ],
              ),
              buildBottomSelect()
            ],
          ),
        ));
  }

  Widget _focusButton() {
    return Obx(
      () => Offstage(
        offstage: !controller.showFocus,
        child: Container(
          width: 50.w,
          height: 23.w,
          decoration: BoxDecoration(
            color:
                controller.focusValue.value ? COLOR.color_63d2ff : COLOR.white,
            border: Border.all(color: COLOR.color_63d2ff),
            borderRadius: BorderRadius.circular(11.5.w),
          ),
          alignment: Alignment.center,
          child: Text(controller.focusValue.value ? "已关注" : "+ 关注",
              style: TextStyle(
                  color: controller.focusValue.value
                      ? COLOR.white
                      : COLOR.color_63d2ff,
                  fontSize: 11.w)),
        ).paddingRight(10.w).onOpaqueTap(controller.focusAction),
      ),
    );
  }

  Widget _moreButton() {
    return Offstage(
      offstage: !controller.showMore,
      child:
          const Icon(Icons.more_horiz_outlined, size: 22, color: Colors.black)
              .paddingRight(15.w)
              .onOpaqueTap(() {
        controller.moreAction();
      }),
    );
  }

  /// 增加时间显示
  Widget _buildAppointmentItem(
      IMMessageModel msg, bool isBottom, bool isShowTime) {
    return Column(
      children: [
        if (isShowTime)
          Padding(
            padding: EdgeInsets.only(),
            child: Text(msg.showTime,
                style: TextStyle(fontSize: 13.w, color: COLOR.color_9f9f9f)),
          ),
        Container(
          height: 81.w,
          margin: EdgeInsets.symmetric(vertical: 8.w),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                AppImagePath.mine_mine_subscription,
              ),
            ),
          ),
          child: Column(
            children: [
              Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 6.0, horizontal: 12.0),
                  child: Row(
                      mainAxisAlignment: msg.isMe
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!msg.isMe)
                          ImageView(
                            src: controller.avatar.value,
                            height: 40.w,
                            width: 40.w,
                            borderRadius: BorderRadius.circular(20.w),
                            defaultPlace: AppImagePath.app_default_avatar,
                          ).onOpaqueTap(() => controller.toUserDetail()),
                        Column(
                          children: [
                            34.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                if (!msg.isMe) 32.horizontalSpace,
                                Text(
                                  "500金币",
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: Color(0xFFc74e42),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                84.horizontalSpace,
                                Container(
                                  width: 64.w,
                                  height: 30.w,
                                  decoration: BoxDecoration(
                                      color: Color(0xFFc74e42),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(30.w))),
                                  alignment: Alignment.center,
                                  child: Text(
                                    "预约",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                if (msg.isMe) 40.horizontalSpace,
                              ],
                            )
                          ],
                        ),
                        if (msg.isMe)
                          ImageView(
                            src: controller.user.user.logo ?? "",
                            height: 40.w,
                            width: 40.w,
                            borderRadius: BorderRadius.circular(20.w),
                            defaultPlace: AppImagePath.app_default_avatar,
                          ),
                      ])),
              if (isBottom)
                SizedBox(
                  height: 30.w,
                ),
            ],
          ),
        )
      ],
    );
  }

  /// 增加时间显示
  Widget _buildShowGirlItem(
      IMMessageModel msg, bool isBottom, bool isShowTime) {
    return Align(
      child: ShowGirlItemWidget(msg, isBottom, isShowTime),
    );
  }

  /// 增加时间显示
  Widget _buildItem(IMMessageModel msg, bool isBottom, bool isShowTime) {

    var msgType = MsgContentType.fromCode(msg.contentType);
    Get.log("===========>msgType ${msgType}  msg.contentType  ${msg.contentType}");

    switch (msgType) {
      case MsgContentType.text:
        return _buildText(msg, isBottom, isShowTime);
      case MsgContentType.image:
        return _buildImg(msg, isBottom, isShowTime);
      case MsgContentType.card:
        return _buildShowGirlItem(msg, isBottom, isShowTime);
      // case MsgContentType.appointment:
      //   return _buildAppointmentItem(msg, isBottom, isShowTime);
    }
  }

  Widget _buildText(IMMessageModel msg, bool isBottom, bool isShowTime) {
    return Column(
      children: [
        if (isShowTime)
          Padding(
            padding: EdgeInsets.only(bottom: 10.w),
            child: Text(msg.showTime,
                style: TextStyle(fontSize: 13.w, color: COLOR.color_9f9f9f)),
          ),
        Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
            child: Row(
                mainAxisAlignment:
                    msg.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!msg.isMe)
                    ImageView(
                      src: controller.avatar.value,
                      height: 40.w,
                      width: 40.w,
                      borderRadius: BorderRadius.circular(20.w),
                      defaultPlace: AppImagePath.app_default_avatar,
                    ).onOpaqueTap(() => controller.toUserDetail()),
                  5.horizontalSpace,
                  Flexible(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 255.w),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 15.w, vertical: 10.w),
                        decoration: BoxDecoration(
                          color: msg.isMe
                              ? COLOR.color_63d2ff
                              : COLOR.color_f3f5f8,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10.w),
                            topRight: Radius.circular(10.w),
                            bottomLeft: Radius.circular(msg.isMe ? 10.w : 0.w),
                            bottomRight: Radius.circular(msg.isMe ? 0.w : 10.w),
                          ),
                        ),
                        child: Text(
                          msg.msgContent ?? '',
                          style: TextStyle(
                            fontSize: 14.w,
                            fontWeight: FontWeight.normal,
                            color: msg.isMe ? COLOR.white : COLOR.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                  5.horizontalSpace,
                  if (msg.isMe)
                    ImageView(
                      src: controller.user.user.logo ?? "",
                      height: 40.w,
                      width: 40.w,
                      borderRadius: BorderRadius.circular(20.w),
                      defaultPlace: AppImagePath.app_default_avatar,
                    ),
                ])),
        if (isBottom)
          SizedBox(
            height: 30.w,
          ),
      ],
    );
  }

  Widget _buildImg(IMMessageModel msg, bool isBottom, bool isShowTime) {
    return Column(
      children: [
        if (isShowTime)
          Padding(
            padding: EdgeInsets.only(bottom: 10.w),
            child: Text(msg.showTime,
                style: TextStyle(fontSize: 13.w, color: COLOR.color_9f9f9f)),
          ),
        Padding(
            padding:
                const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
            child: Row(
                mainAxisAlignment:
                    msg.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!msg.isMe)
                    ImageView(
                      src: controller.avatar.value,
                      height: 40.w,
                      width: 40.w,
                      borderRadius: BorderRadius.circular(20.w),
                      defaultPlace: AppImagePath.app_default_avatar,
                    ).onOpaqueTap(() => controller.toUserDetail()),
                  5.horizontalSpace,
                  Flexible(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 255.w),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 15.w, vertical: 10.w),
                        decoration: BoxDecoration(
                          color: msg.isMe
                              ? COLOR.color_63d2ff
                              : COLOR.color_f3f5f8,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(10.w),
                            topRight: Radius.circular(10.w),
                            bottomLeft: Radius.circular(msg.isMe ? 10.w : 0.w),
                            bottomRight: Radius.circular(msg.isMe ? 0.w : 10.w),
                          ),
                        ),
                        child: ImageView(
                          src: msg.msgContent ?? '',
                          width: 120.w,
                          height: 160.w,
                        ),
                      ),
                    ),
                  ),
                  5.horizontalSpace,
                  if (msg.isMe)
                    ImageView(
                      src: controller.user.user.logo ?? "",
                      height: 40.w,
                      width: 40.w,
                      borderRadius: BorderRadius.circular(20.w),
                      defaultPlace: AppImagePath.app_default_avatar,
                    ),
                ])),
        if (isBottom)
          SizedBox(
            height: 30.w,
          ),
      ],
    );
  }

  /// 开通会员
  Widget _openVipView() {
    return Positioned(
        left: 15.w,
        bottom: 0,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 7.w, horizontal: 13.w),
          decoration: BoxDecoration(
              color: COLOR.color_ffe763,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(15.w),
                topRight: Radius.circular(15.w),
                bottomLeft: Radius.zero,
                bottomRight: Radius.circular(15.w),
              )),
          child: Text(controller.openVipText,
              style: TextStyle(color: COLOR.black, fontSize: 12.w)),
        ).onOpaqueTap(controller.toVip));
  }

  showPicker() {
    if (kIsWeb) {
      controller.pickImage(3);
      return;
    }
    controller.pickImage(1);
  }

  buildBottomSelect() {
    return Obx(() => controller.showBottomAppoint.value
        ? Container(
            height: 95.w,
            child: Row(
              children: [
                Container(
                  width: 64.w,
                  height: 64.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          controller.selectBottomAppoint.value == 0
                              ? AppImagePath.mine_message_bottom_select_bg
                              : AppImagePath.mine_message_bottom_bg),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ImageView(
                        src: controller.selectBottomAppoint.value == 0
                            ? AppImagePath.mine_message_bottom_select_wallet
                            : AppImagePath.mine_message_bottom_wallet,
                        width: 32.w,
                        height: 32.w,
                      ),
                      Text(
                        "500",
                        style: TextStyle(
                            color: controller.selectBottomAppoint.value == 0
                                ? Color(0xFFc74e42)
                                : COLOR.color_999999),
                      )
                    ],
                  ),
                ).onOpaqueTap(() {
                  controller.setSelectBottomAppoint(0);
                }),
                18.horizontalSpace,
                Container(
                  width: 64.w,
                  height: 64.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          controller.selectBottomAppoint.value == 1
                              ? AppImagePath.mine_message_bottom_select_bg
                              : AppImagePath.mine_message_bottom_bg),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ImageView(
                        src: controller.selectBottomAppoint.value == 1
                            ? AppImagePath.mine_message_bottom_select_wallet
                            : AppImagePath.mine_message_bottom_wallet,
                        width: 32.w,
                        height: 32.w,
                      ),
                      Text(
                        "1000",
                        style: TextStyle(
                            color: controller.selectBottomAppoint.value == 1
                                ? Color(0xFFc74e42)
                                : COLOR.color_999999),
                      )
                    ],
                  ),
                ).onOpaqueTap(() {
                  controller.setSelectBottomAppoint(1);
                }),
                18.horizontalSpace,
                Container(
                  width: 64.w,
                  height: 64.w,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                          controller.selectBottomAppoint.value == 2
                              ? AppImagePath.mine_message_bottom_select_bg
                              : AppImagePath.mine_message_bottom_bg),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ImageView(
                        src: controller.selectBottomAppoint.value == 2
                            ? AppImagePath.mine_message_bottom_select_wallet
                            : AppImagePath.mine_message_bottom_wallet,
                        width: 32.w,
                        height: 32.w,
                      ),
                      Text(
                        "200",
                        style: TextStyle(
                            color: controller.selectBottomAppoint.value == 2
                                ? Color(0xFFc74e42)
                                : COLOR.color_999999),
                      )
                    ],
                  ),
                ).onOpaqueTap(() {
                  controller.setSelectBottomAppoint(2);
                }),
              ],
            ),
          )
        : SizedBox());
  }

  _buildHeadWidget() {
    return Obx(() => Container(
          height: 64.w,
          padding: EdgeInsets.only(left: 18.w, right: 100.w),
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [Color(0xFFfdd0cd), Color(0xFFffd2d2)])),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  ImageView(
                    src: controller.avatar.value,
                    height: 40.w,
                    width: 40.w,
                    borderRadius: BorderRadius.circular(20.w),
                    defaultPlace: AppImagePath.app_default_avatar,
                  ).onOpaqueTap(() => controller.toUserDetail()),
                  12.horizontalSpace,
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.title.value,
                        style: TextStyle(
                            color: COLOR.color_333333,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      ImageView(
                        src: AppImagePath.mine_mine_zhizun,
                        width: 47.w,
                        height: 16.w,
                      )
                    ],
                  ),
                ],
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 4.w,
                        height: 4.w,
                        child: SizedBox(),
                        decoration: BoxDecoration(
                            color: Color(0xFFfc2e703f),
                            borderRadius: BorderRadius.circular(4.w),
                            border: Border.all(
                                color: Color(0xFFff0052), width: 0.5)),
                      ),
                      4.horizontalSpace,
                      Text(
                        "爽约次数:",
                        style: TextStyle(
                            color: COLOR.color_333333,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      12.horizontalSpace,
                      Text(
                        "${controller.userInfo.value.dishonestyNum ?? 0}",
                        style: TextStyle(
                          color: COLOR.color_333333,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        width: 4.w,
                        height: 4.w,
                        child: SizedBox(),
                        decoration: BoxDecoration(
                            color: Color(0xFFfc2e703f),
                            borderRadius: BorderRadius.circular(4.w),
                            border: Border.all(
                                color: Color(0xFFff0052), width: 0.5)),
                      ),
                      4.horizontalSpace,
                      Text(
                        "爽约次数:",
                        style: TextStyle(
                            color: COLOR.color_333333,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      12.horizontalSpace,
                      Text(
                        "${controller.userInfo.value.reservationNum ?? 0}",
                        style: TextStyle(
                          color: COLOR.color_333333,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ));
  }
}
