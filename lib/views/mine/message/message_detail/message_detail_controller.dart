import 'dart:collection';
import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:pinchage_app/zim/im_message_helper.dart';

import '../../../../components/easy_toast.dart';
import '../../../../components/image_picker/easy_image_picker.dart';
import '../../../../event_bus/event_bus.dart';
import '../../../../event_bus/events/events.dart';
import '../../../../http/api/api.dart';
import '../../../../http/service/api_service.dart';
import '../../../../model/image_upload_resp_model.dart'
    show ImageUploadRspModel;
import '../../../../model/meet/meet_user_detail_model.dart';
import '../../../../model/user/user_info_model.dart' show UserInfo;
import '../../../../services/storage_service.dart';
import '../../../../services/user_service.dart';
import '../../../../utils/loading_dialog.dart'
    show closeDialog, showCustomDialog;
import '../../../../zim/im_enum.dart';
import '../../../../zim/im_ext.dart';
import '../../../../zim/im_message_model.dart';
import '../../../../zim/im_service.dart';
import '../../../../zim/im_storage_service.dart';

class MessageDetailPageController extends GetxController {
  late StreamSubscription<ClearMessageEvent> _subscription;

  late int conversationId;
  late IMMessageType conversationType;
  Uint8List? _imgFile;
  var showOpenVip = false.obs;
  var showFocus = false;
  var showMore = false;
  int toUserId = 0;

  final messageList = <IMMessageModel>[];
  final service = Get.find<ImStorageService>();
  final imService = Get.find<ImService>();
  final user = Get.find<UserService>();
  var title = "".obs;
  var userInfo = Rx<UserInfo>(UserInfo.fromJson({}));
  var avatar = "".obs;
  var focusValue = false.obs;
  var isFromUser = false;

  String get openVipText => _isBot() ? '开通会员解锁更多次数' : '开通会员解锁无限畅聊';

  String get inputText =>
      "每日免费${_isBot() ? (user.user.dailyAiChatNum ?? 0) : (user.user.dailyPrivateChatNum ?? 0)}条消息";

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final TextEditingController inputController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  void scrollToBottom() {
    scrollToBottomInter();
    Future.delayed(const Duration(milliseconds: 300), () {
      scrollToBottomInter();
    });
  }

  /// 获取用户信息
  getFollowStatus() async {
    final result = await Api.getFollowStatus(
      toUserId: conversationId,
    );
    focusValue.value = result;
  }

  /// 获取楼风详情，用于发送卡片消息
  getMeetingDetail() async {
    String? meetingId = Get.arguments?[IMMessageParamEnum.MEETING_ID] ?? "";
    // String? meetingId = "77935";
    logger.d("Get.arguments = ${Get.arguments}");
    if (meetingId?.isNotEmpty == true) {
      logger.d("meetingId = $meetingId");
      try {
        final result = await httpInstance.get(
          url: 'meet/user/dtl',
          queryMap: {"meetUserId": meetingId},
        );

        MeetUserDetailModel model = MeetUserDetailModel.fromMap(result);

        sendMessage(
            contentType: MsgContentType.card,
            meetingModel: IMContentModel(
                logo: model.logo,
                nickName: model.nickName,
                price: model.price.toString(),
                bottomContent: ImMessageHelper.assembleContent(model),
                userId: model.meetUserId,
                userType: 3,
                unlockGold: model.unlockGold,
                unlock: model.isUnlock,
                monthPrice: model.monthPrice.toString()));
      } catch (e) {
        debugPrint('getTeaStickersDetail error: $e');
      }
    }
  }

  void scrollToBottomInter() {
    if (scrollController.hasClients) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  /// 发送消息
  /// 现在支持多种消息类型
  /// 增加卡片、图片消息
  void sendMessage(
      {IMContentModel? meetingModel,
      String? imgPath,
      MsgContentType? contentType}) async {
    String content;
    switch (contentType) {
      case null:
      case MsgContentType.text:
        // case MsgContentType.appointment:
        content = inputController.text;
        break;
      case MsgContentType.image:
        content = imgPath ?? "";
        break;
      case MsgContentType.card:
        content = ImMessageHelper.getCardContent(meetingModel!);
        break;
    }
    if (content.isEmpty) {
      return;
    }
    imService.sendMessage(
        to: conversationId,
        content: content,
        type: sendType,
        contentType: contentType,
        canSend: () {
          inputController.text = "";
        });

    scrollToBottom();
  }

  ///关注
  void focusAction() {
    Api.followOrUnfollow(
      toUserId: conversationId,
      isAttention: focusValue.value,
    ).then((value) {
      if (value) {
        focusValue.value = !focusValue.value;
      }
    });
  }

  ///更多按钮
  void moreAction() {}

  void toVip() {
    Get.toVip();
  }

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    conversationId = args?[IMMessageParamEnum.CONVERSATION_ID] ?? 0;
    conversationType =
        args?[IMMessageParamEnum.CONVERSATION_TYPE] ?? IMMessageTypeEnum.USER;

    var list = service.getMessageListByConversationId(conversationId);

    // 初始化会话详情
    messageList.assignAll(list);
    // 检查数据 中卡片信息，
    for (IMMessageModel msg in messageList) {
      var msgType = MsgContentType.fromCode(msg.contentType);
      if (MsgContentType.card == msgType) {
        Map<String, dynamic> map = jsonDecode(msg.msgContent ?? "");
        if (map["title"] == null) {
          String url = "${map["logo"]}";
        }
      }
    }
    //标记已读，并且刷新会话列表
    IMExt.refreshSingleConversation(conversationId);

    //设置UI信息
    setInfo();
    // 获取用户信息
    if (!_isBot()) {
      // getFollowStatus();
      getMeetingDetail();
    }
    _subscription = EventBusInst.listen<ClearMessageEvent>((event) {
      if (messageList.isNotEmpty) {
        listKey.currentState?.removeAllItems((context, animation) {
          return FadeTransition(opacity: animation, child: Container());
        });
      }
      messageList.clear();
    });
  }

  deleteMessage(String messageId, Function() deleteHandler) {
    int index = messageList.indexWhere((e) => e.msgId == messageId);
    listKey.currentState?.removeItem(index, (context, animation) {
      return FadeTransition(opacity: animation, child: Container());
    });
    messageList.removeWhere((e) => e.msgId == messageId);
    if (messageList.isNotEmpty) {
      /// 同步最后一条
      Get.find<ImStorageService>().updateConversation(messageList.last);
    }
    deleteHandler();
  }

  @override
  void onReady() {
    super.onReady();

    //这里maxScrollExtent无法跳到底部
    tryScrollToBottom();
    Future.delayed(const Duration(milliseconds: 50), tryScrollToBottom);
    Future.delayed(const Duration(milliseconds: 150), tryScrollToBottom);

    setBotFirstMessage();
  }

  //设置机器人自动打招呼
  void setBotFirstMessage() async {
    if (messageList.isEmpty) {
      if (_isBot()) {
        var firstMessage = imService.buildBotMessageEntity();
        await service.saveMessage(firstMessage);
        onReceiveMessage(firstMessage);
      }
    }
  }

  void tryScrollToBottom() {
    if (scrollController.hasClients) {
      scrollController.jumpTo(scrollController.position.maxScrollExtent);
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    _subscription.cancel();
    super.onClose();
  }

  ///设置对方属性
  setInfo() {
    var titleAndAvatar = IMExt.getConversationTitleAndAvatar(conversationId);
    title.value = titleAndAvatar[IMMessageParamEnum.TITLE] ?? "";
    avatar.value = titleAndAvatar[IMMessageParamEnum.AVATAR] ?? "";

    if (title.value.isEmpty) {
      ///对新用户发起私聊
      getUserInfo(conversationId);
    }
    toUserId = conversationId;

    showMore = !_isBot();
    showFocus = !_isBot();
    showOpenVip.value = !user.isVIP;
  }

  bool _isBot() {
    return conversationId == IMAIAttrEnum.ID;
  }

  /// 业务决定，目前仅一种
  SendType get sendType {
    return SendType.CHAT;
  }

  Future getUserInfo(int userId) async {
    final result = await Api.getUserInfo(
      userId: userId,
    );
    if (result != null) {
      userInfo.value = result;
    }
    title.value = result?.nickName ?? "";
    avatar.value = result?.logo ?? "";
  }

  /// 接收来自 IMService 的新消息（仅当前会话时调用）
  void onReceiveMessage(IMMessageModel model) {
    // 判断是否为当前会话的消息
    if (model.fromId == conversationId || model.toId == conversationId) {
      insertMessage(model);
      IMExt.refreshSingleConversation(conversationId);
    }
  }

  void insertMessage(IMMessageModel message) {
    messageList.add(message);
    listKey.currentState?.insertItem(messageList.length - 1);

    Future.delayed(const Duration(milliseconds: 100), () {
      scrollToBottom();
    });
  }

  //页面显示时 判断下Vip状态
  void onShow() async {
    await user.updateAPIUserInfo();
    showOpenVip.value = !user.isVIP;
  }

  void toUserDetail() {
    if (!_isBot()) {
      Get.toBloggerDetail(userId: conversationId);
    }
  }

  Future<void> pickImage(int index) async {
    final imageFile = index == 2
        ? await EasyImagePicker.pickSingleImageGrantCamera()
        : await EasyImagePicker.pickSingleImageGrant();
    final bytes = await imageFile?.bytes;
    if (bytes != null) {
      _imgFile = bytes;
      postUploadImg(_imgFile!);
    }
  }

  Future postUploadImg(Uint8List bytes) async {
    showCustomDialog(Get.context!, "正在发送中,请稍候..");
    try {
      ImageUploadRspModel? resp =
          await httpInstance.uploadImage(bytes, (int count, int total) {});
      if (resp != null) {
        final result = resp!.fileName;
        List<String> imgs = [];
        imgs.add(result!);
        // try {
        //   await Api.sendPrivateChatMessage(imgs: imgs, toUserId: toUserId);
        //   // onRefresh();
        // } catch (e) {
        //   if (e is Map) {}
        // }
        sendMessage(imgPath: result, contentType: MsgContentType.image);
      }
    } catch (_) {
      EasyToast.show('发送失败');
    }
    closeDialog(Get.context!);
  }

  RxBool showBottomAppoint = false.obs;
  RxInt selectBottomAppoint = 0.obs;

  void setSelectBottomAppoint(int index) {
    this.selectBottomAppoint.value = index;
    update();
  }

  void setShowBottomAppoint() {
    this.showBottomAppoint.value = !showBottomAppoint.value;
    update();
  }
}
