import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:json2dart_safe/json2dart.dart';
import 'package:pinchage_app/event_bus/event_bus.dart';
import 'package:pinchage_app/event_bus/events/events.dart';
import 'package:pinchage_app/model/message/message_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/services/storage_service.dart';

import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/zim/im_conversation_model.dart';
import 'package:pinchage_app/zim/im_message_model.dart';
import 'package:intl/intl.dart';
import 'package:pinchage_app/zim/im_storage_service.dart';

import '../views/mine/message/message_center/message_center_page_controller.dart';
import '../views/mine/message/message_detail/message_detail_controller.dart';
import 'im_enum.dart';

/// 逻辑和UI拓展封装
class IMExt {
  IMExt._();

  ///消息发送失败时，需要从会话列表里面删除
  static void deleteMessage(String messageId) {
    Get.find<ImStorageService>().deleteMessage(messageId);
  }

  ///展示消息不足或者点击充值时的弹框
  static void showVipDialog() {}

  ///刷新所有会话
  static void refreshConversationList() {
    if (Get.isRegistered<MessageCenterPageController>()) {
      final listController = Get.find<MessageCenterPageController>();
      listController.loadConversationList();
    }
  }

  ///创建机器人
  static IMConversationModel createAiBotConversation() {
    return IMConversationModel(
        conversationId: IMAIAttrEnum.ID,
        lastMessage: "",
        lastTimestamp: null,
        unreadCount: 0,
        title: IMAIAttrEnum.NAME,
        avatar: IMAIAttrEnum.AVATAR);
  }

  /// 将某个会话标记为已读，并刷新该条会话记录
  static Future<void> refreshSingleConversation(int conversationId) async {
    Get.find<ImStorageService>().markAllAsRead(conversationId);
  }

  /// 刷新当前会话详情
  static void refreshCurrentConversation(IMMessageModel model) {
    // 如果是当前聊天对象，刷新详情和列表
    final controller = Get.isRegistered<MessageDetailPageController>()
        ? Get.find<MessageDetailPageController>()
        : null;
    controller?.onReceiveMessage(model);
    IMExt.refreshConversationList();
  }

  /// 获取会话标题和头像（根据 userId 判断）
  static Map<String, String> getConversationTitleAndAvatar(int conversationId) {
    var storageService = Get.find<ImStorageService>();

    var conversation = storageService.getConversation(conversationId);

    return {
      IMMessageParamEnum.TITLE: conversation?.title ?? "",
      IMMessageParamEnum.AVATAR: conversation?.avatar ?? "",
    };
  }
}

class DomainModel{
  String? domain;

  DomainModel({this.domain,});

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('domain',domain);
  }

  DomainModel.fromJson(Map<String, dynamic> json) {
   domain=json.asString('domain');
  }

  static DomainModel toBean(Map<String, dynamic> json) => DomainModel.fromJson(json);
}
extension MessageExt on IMMessageModel {

  /// 是否是自己发送的
  bool get isMe {
    return fromId == Get.find<UserService>().user.userId;
  }

  /// 展示时间
  String get showTime {
    if (msgDate == null) return '';
    final now = DateTime.now();
    final dt = DateTime.fromMillisecondsSinceEpoch(msgDate!);
    final diff = now.difference(dt);

    // 获取今天凌晨 & 昨天凌晨时间
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    if (dt.isAfter(today)) {
      // 今天
      return DateFormat('HH:mm').format(dt);
    } else if (dt.isAfter(yesterday)) {
      // 昨天
      return '昨天 ${DateFormat('HH:mm').format(dt)}';
    } else if (now.year == dt.year && diff.inDays <= 365) {
      // 同一年，显示 MM-dd
      return DateFormat('MM-dd').format(dt);
    } else {
      // 超过一年
      return DateFormat('yyyy-MM-dd').format(dt);
    }
  }

  //获取会话ID
  int get conversationId {
    var user = Get.find<UserService>().user;
    //获取对方的userId
    if (fromId == user.userId) {
      return toId ?? 0;
    } else {
      return fromId ?? 0;
    }
  }

  String get listShow{
    var type = MsgContentType.fromCode(contentType);
    switch(type){
      case MsgContentType.text:
        return msgContent??"";
      case MsgContentType.image:
        return "[图片]";
      case MsgContentType.card:
        return "[卡片消息]";
    }
  }


}

extension ConversationExt on IMConversationModel {
  /// 展示时间
  String get showTime {
    if (lastTimestamp == null || lastTimestamp == 0) return '';
    final now = DateTime.now();
    final dt = DateTime.fromMillisecondsSinceEpoch(lastTimestamp!);
    final diff = now.difference(dt);

    // 获取今天凌晨 & 昨天凌晨时间
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    if (dt.isAfter(today)) {
      // 今天
      return DateFormat('HH:mm').format(dt);
    } else if (dt.isAfter(yesterday)) {
      // 昨天
      return '昨天 ${DateFormat('HH:mm').format(dt)}';
    } else if (now.year == dt.year && diff.inDays <= 365) {
      // 同一年，显示 MM-dd
      return DateFormat('MM-dd').format(dt);
    } else {
      // 超过一年
      return DateFormat('yyyy-MM-dd').format(dt);
    }
  }



  ///复制
  IMConversationModel copyWith({
    int? conversationId,
    String? lastMessage,
    String? listShow,
    int? lastTimestamp,
    int? unreadCount,
    String? title,
    String? avatar,
  }) {
    return IMConversationModel(
      conversationId: conversationId ?? this.conversationId,
      lastMessage: lastMessage ?? this.lastMessage,
      listShow: listShow ?? this.listShow,
      lastTimestamp: lastTimestamp ?? this.lastTimestamp,
      unreadCount: unreadCount ?? this.unreadCount,
      title: title ?? this.title,
      avatar: avatar ?? this.avatar,
    );
  }
}
