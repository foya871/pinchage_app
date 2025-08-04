import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toastification/toastification.dart';

import '../../../../event_bus/event_bus.dart';
import '../../../../event_bus/events/events.dart';
import '../../../../routes/routes.dart';
import '../../../../services/notice_service.dart';
import '../../../../utils/ad_jump.dart';
import '../../../../utils/logger.dart';
import '../../../../zim/im_conversation_model.dart';
import '../../../../zim/im_service.dart';
import '../../../../zim/im_storage_service.dart';
import '../../message_information/message_announcement_page.dart' show MessageAnnouncementPage;
import '../../message_information/message_evaluate_page.dart' show MessageEvaluatePage;
import '../../message_information/message_official_complaint_page.dart';

class MessageCenterPageController extends GetxController {
  late StreamSubscription<ClearMessageEvent> _subscription;
  final conversationList = <IMConversationModel>[].obs;
  final service = Get.find<ImStorageService>();

  var noticeService = Get.find<NoticeService>();
  RxBool isShowNoNetwork=false.obs;
  @override
  void onInit() {
    super.onInit();
    //防止进入后删除消息，再点击toast
    toastification.dismissAll(delayForAnimation: false);
    loadConversationList();

    /// 监听删除消息
    _subscription = EventBusInst.listen<ClearMessageEvent>((event) {
      int conversationId = event.conversationId;
      int index = conversationList.indexWhere(
          (conversation) => conversation.conversationId == conversationId);
      if (index >= 0) {
        deleteConversationAtIndex(index,
            deleteConversation: event.clearConversation);
      }
    });
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }

  /// 客服
  void toCustomerAction() => kOnLineService();

  // 互动
  void toInteraction() => {};

  //获赞
  void toPraiseMe() => {};

  //我的话题
  void toMyTopic() => {};

  //公告
  void toNotice() => {};

  /// 所有已读
  void clearMessage() async {
    await service.clearAllUnread();
    loadConversationList();
  }

  /// 顶部操作
  void operateAtIndex(int index) {
    switch (index) {
      case 0:
        toNotice();
        break;
      case 1:
        toInteraction();
        break;
      case 2:
        toPraiseMe();
        break;
      case 3:
        toMyTopic();
        break;
    }
  }

  /// 加载会话列表
  void loadConversationList() {
    final conversations = service.getAllConversations();
    logger.d("${ImService.TAG}conversations $conversations");
    conversationList.assignAll(conversations);
    conversationList.refresh();
  }
  void updateNetwork(bool isShowNoNetwork){
    this.isShowNoNetwork.value=isShowNoNetwork;
  }

  /// 移除会话
  void deleteConversationAtIndex(int index,
      {bool deleteConversation = true}) async {
    int convId = conversationList[index].conversationId ?? 0;
    await service.deleteConversation(convId,
        deleteConversation: deleteConversation);
    if (deleteConversation) {
      conversationList.removeAt(index);
      conversationList.refresh();
    } else {
      var conversation = service.getConversation(convId);
      if (conversation != null) {
        conversationList[index] = conversation;
        conversationList.refresh();
      }
    }
  }

  ///跳转详情
  void toDetail(int conversationId) {
    Get.toMessageDetail(conversationId: conversationId);
  }

  /// 将某个会话标记为已读，并刷新该条会话记录
  Future<void> markConversationAsReadAndUpdate(int conversationId) async {
    await service.markAllAsRead(conversationId);
    final index =
        conversationList.indexWhere((e) => e.conversationId == conversationId);
    if (index != -1) {
      var conversation = service.getConversation(conversationId);
      if (conversation != null) {
        conversationList[index] = conversation;
        conversationList.refresh();
      }
    }
  }

  void onShow() {}

  onClick(String title){
    Get.log("===========> title  ${title}");

    switch(title){
      case "公告":
        Navigator.push(
          Get.context!,
          MaterialPageRoute(
            builder: (context) => const MessageAnnouncementPage(),

          ),
        );
        break;
      case "评价":
        Navigator.push(
          Get.context!,
          MaterialPageRoute(
            builder: (context) => const MessageEvaluatePage(),
          ),
        );
        break;
      case "在线客服":
        kOnLineService();
        break;
      case "官方投诉":
        Navigator.push(
          Get.context!,
          MaterialPageRoute(
            builder: (context) => const MessageOfficialComplaintPage(),
          ),
        );
        break;
      case "发布":
        Get.toNamed(Routes.minePublish, parameters: {'title': "粉丝"});
        break;
      case "粉丝":
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "粉丝"});
        break;
      case '收藏':
        Get.toNamed(Routes.mine_new_followers);
        break;
      case "消息通知":
        Get.toNamed(Routes.minesmessagesystemnotice);
        break;
    }
  }
}
