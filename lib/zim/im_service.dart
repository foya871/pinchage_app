import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/event_bus/events/events.dart';
import 'package:pinchage_app/http/service/api_service.dart';
import 'package:pinchage_app/model/user/user_info_model.dart';
import 'package:pinchage_app/zim/im_message_helper.dart';
import 'package:toastification/toastification.dart';
import 'package:web_socket_client/web_socket_client.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/services/notice_service.dart';
import 'package:pinchage_app/services/storage_service.dart';
import 'package:pinchage_app/zim/im_ext.dart';
import 'package:pinchage_app/zim/im_message_model.dart';
import 'package:pinchage_app/zim/im_storage_service.dart';

import '../event_bus/event_bus.dart' show EventBusInst;
import '../routes/routes.dart';
import '../services/user_service.dart';
import '../utils/logger.dart';
import 'im_enum.dart';

/// 此类是 WebSocket 即时通讯服务，负责连接、消息监听、发送、断开与重连等功能。
class ImService extends GetxService with ChangeNotifier {
  static const TAG = "ImService";

  static WebSocket? _socket;

  /// 订阅以监控 WebSocket 连接状态变化。
  StreamSubscription? _connectionStateSubscription;

  /// 定时器，用于发送周期性心跳消息。
  Timer? _heartbeatTimer;

  /// 最大重连尝试次数。
  final int _reconnectAttempts = 5;

  /// 当前重连尝试次数。
  int _currentAttempts = 0;

  /// 重试步长
  final int _retryStepSecond = 5;

  static const int _maxStepSecond = 50;

  ///链接IM
  static bool _isConnecting = false;

  ///彻底解决userId为0的情况，不依赖外部初始化和网络
  ///增加自主获取用户信息和重试机制
  Future<(String, int)> _getUserData() async {
    final local = Get.find<StorageService>();
    final map = local.userInfo;
    if (map == null) {
      Future.delayed(const Duration(seconds: 5), () => connectIM());
      return ("", 0);
    }
    final model = UserInfo.fromJson(Map<String, dynamic>.from(map));
    final token = local.token ?? '';
    final userId = model.userId ?? 0;
    final no = token.isEmpty || userId == 0;
    if (no) {
      ///
      await Get.find<UserService>().updateAPIUserInfo();
      return _getUserData();
    } else {
      return (token, userId);
    }
  }

  /// 生成 WebSocket 连接地址
  Future<String> generateSocketUrl() async {
    final (token, userId) = await _getUserData();

    if (token.isEmpty || userId == 0) {
      return "";
    }

    String domain = await _imAPI();
    if (domain.startsWith("https")) {
      domain = domain.replaceAll('https', 'wss');
    }
    if (domain.startsWith("http")) {
      domain = domain.replaceAll('http', 'wss');
    }
    debugPrint('domain = $domain');
    if (domain.isEmpty) {
      Future.delayed(const Duration(seconds: 5), () => connectIM());
      return "";
    }

    // final terminate = Platform.operatingSystem;
    final terminate = 'ios';
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final rand = Random();
    // final s =
    //     List.generate(16, (_) => chars[rand.nextInt(chars.length)]).join();
    final s = "fbeadfe7f88dfa00aae50060fc95be28";
    final t = DateTime.now().millisecondsSinceEpoch;
    const EIO = 3;
    const transport = "websocket";
    final queryParams =
        '/app/?userId=$userId&terminate=$terminate&s=$s&t=$t&EIO=$EIO&transport=$transport';
    var url = '$domain$queryParams';
    debugPrint("$TAG url = $url");
    return url;
  }

  Future<String> _imAPI() async {
    DomainModel response = await httpInstance.get(
        url: 'broker/chat/getDomain', complete: DomainModel.fromJson);
    return response.domain ?? "";
  }

  ///链接IM
  connectIM() async {
    if (_isConnecting) {
      logger.d('$TAG 已在连接中，忽略本次调用');
      return;
    }
    _isConnecting = true;

    disconnect();
    var data = await generateSocketUrl();

    if (data.isEmpty) {
      logger.d("$TAG generateSocketUrl 为空");
      _isConnecting = false;
      return;
    }
    ;

    final url = data;
    //重连策略
    var backoff = LinearBackoff(
      initial: const Duration(seconds: 0),
      increment: const Duration(seconds: 2),
      maximum: const Duration(seconds: 10),
    );

    _socket = WebSocket(Uri.parse(url), backoff: backoff);

    logger.d('$TAG url = $url');
    _addConnectionListener();
    _addMessageListener();
    _isConnecting = false;
  }

  /// 监听连接状态变化。
  _addConnectionListener() {
    _connectionStateSubscription = _socket?.connection.listen(
      (state) {
        // 记录连接状态变化。
        var imStatus = ImStatus.mapping(state.hashCode);
        logger.d('$TAG connection state: $imStatus');
        if (imStatus == ImStatus.disconnecting) {
          var disconnected = state as Disconnected;
          var connectError =
              'connection status = disconnected error = :${disconnected.error} '
              'code = ${disconnected.code}  '
              'reason = ${disconnected.reason}'
              'stackTrace ${disconnected.stackTrace}';
          logger.e('$TAG $connectError');
          if (disconnected.code == 1000) return;
          // _reportConnectErrorLog(connectError);
          _reconnect();
        }
        if (imStatus == ImStatus.reconnecting) {
          _reconnect();
        }

        if (imStatus == ImStatus.connected) {
          _currentAttempts = 0;
          Get.find<NoticeService>().firstSyncData();
        }
      },
      onError: (error) {
        // 记录错误并尝试重连。
        logger.e('$TAG connection error: $error');
        // _reportConnectErrorLog(error.toString());
        _reconnect();
      },
      onDone: () {
        // 当连接关闭时，尝试重连。
        logger.d('$TAG connection closed.');
        _reconnect();
      },
    );
  }

  void handleSocketMessage(String msg) {
    final type = SocketIOMessageType.parse(msg);

    logger.d('$TAG [SocketIO] 数据: $msg');
    switch (type) {
      case SocketIOMessageType.open:
        final data = jsonDecode(msg.substring(1));
        logger.d('$TAG [SocketIO] 握手数据: $data');
        break;

      case SocketIOMessageType.connect:
        logger.d('$TAG [SocketIO] 连接成功');
        _startHeart();
        break;

      case SocketIOMessageType.disconnect:
        logger.d('$TAG [SocketIO] 命名空间断开');
        break;

      case SocketIOMessageType.ping:
        logger.d('$TAG [SocketIO] 收到 PING（客户端应回复 pong）');
        break;

      case SocketIOMessageType.pong:
        logger.d('$TAG [SocketIO] 收到 PONG，连接正常');
        break;

      case SocketIOMessageType.close:
        logger.d('$TAG [SocketIO] Engine.IO 连接已关闭');
        _reconnect();
        break;

      case SocketIOMessageType.event:
        // final payload = msg.substring(2);
        // final data = jsonDecode(payload);
        // final event = data[0];
        // final content = data[1];
        // EventBusInst.fire(SocketEvent(payload));
        // logger.d('$TAG [SocketIO] 事件: $event, 数据: $content');
        _handleSocketEventMessage(msg);
        break;

      case SocketIOMessageType.ack:
        logger.d('$TAG [SocketIO] 收到 ACK 确认: $msg');
        break;

      case SocketIOMessageType.error:
        logger.d('$TAG [SocketIO] 收到错误消息: $msg');
        break;

      case SocketIOMessageType.message:
        logger.d('$TAG [SocketIO] 收到应用层消息: $msg');
        break;
      case SocketIOMessageType.unknown:
        logger.d('$TAG [SocketIO] 收到未知消息: $msg');
        break;
    }
  }

  //处理并解析事件
  void _handleSocketEventMessage(String msg) {
    // 去掉前缀 42 或 42N（ack id 可能存在）
    final startIndex = msg.indexOf('[');
    if (startIndex == -1) {
      logger.e('[SocketIO] 事件格式错误: $msg');
      return;
    }

    final jsonPart = msg.substring(startIndex);
    try {
      final List<dynamic> data = jsonDecode(jsonPart);
      final event = data[0];
      final payload = data.length > 1 ? data[1] : null;

      logger.d('$TAG [SocketIO] 事件: $event');
      logger.d('$TAG [SocketIO] 数据: $payload');

      if (event == 'CHAT' && payload != null) {
        final messages = payload is List ? payload : [payload];
        for (final item in messages) {
          if (item is Map<String, dynamic> &&
              item['chatMsg'] is Map<String, dynamic>) {
            final chat = item['chatMsg'] as Map<String, dynamic>;
            final content = chat['msgContent'];
            final from = chat['fromNickName'];
            logger.d('$TAG [SocketIO] 聊天内容: $from : $content');

            final model = IMMessageModel.fromJson(chat);
            logger.d('$TAG [SocketIO] model: $model');

            _dispatchBusinessMessage(model);
          } else {
            logger.w('$TAG 收到无法解析的 CHAT 数据: $item');
          }
        }
      }
    } catch (e) {
      logger.e('[SocketIO] JSON 解析失败: $e');
    }
  }

  /// 消息监听
  _addMessageListener() {
    _socket?.messages.listen((message) {
      /// 接收到的消息统一为字符串
      if (message != null && message is String) {
        logger.d('$TAG 原始消息 ：接收到消息 : >>>>>>$message');
        handleSocketMessage(message);
      }
    });
  }

  ///业务消息分发
  void _dispatchBusinessMessage(IMMessageModel model) async {
    final storage = Get.find<ImStorageService>();
    await storage.saveMessage(model);

    final conversationId = model.isMe ? model.toId ?? 0 : model.fromId ?? 0;
    // 判断是否处于聊天页面
    var isOnChatDetailPage = Get.currentRoute == Routes.mineMessageDetail;
    //是否是目标发来的消息
    var isFromTarget =
        Get.arguments?[IMMessageParamEnum.CONVERSATION_ID] == conversationId;
    if (isOnChatDetailPage) {
      if (isFromTarget) {
        // 如果是当前聊天对象，刷新详情和列表
        IMExt.refreshCurrentConversation(model);
      } else {
        //isFromTarget = false 在和A聊天（但是收到B发来的消息，刷新会话列表）
        IMExt.refreshConversationList();
      }
    } else if (Get.currentRoute == Routes.mineMessageCenter) {
      // 如果是会话列表页面，仅刷新会话列表
      IMExt.refreshConversationList();
    } else {
      toastification.dismissAll(delayForAnimation: true);
      toastification.show(
        title: TextView(text: "收到一条新消息：${model.msgContent ?? ''}"),
        showIcon: false,
        autoCloseDuration: const Duration(seconds: 5),
        animationDuration: const Duration(milliseconds: 300),
        animationBuilder: (context, animation, alignment, child) {
          return ScaleTransition(
            scale: animation,
            child: child,
          );
        },
        style: ToastificationStyle.flat,
        callbacks: ToastificationCallbacks(
          onTap: (toast) {
            toastification.dismiss(toast); // 点击关闭当前 toast
            ///如果不在当前聊天路由 跳进聊天页面
            Get.toMessageDetail(conversationId: conversationId);
          },
        ),
      );
    }
  }

  ///开始链接
  void _startHeart() {
    /// 10秒发送心跳包。
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 10), (timer) {
      _socket?.send(SocketIOMessageType.ping.code);
    });
  }

  /// 主动断开 WebSocket 连接 切换登陆的时候可能会用到
  void disconnect() {
    // 取消心跳定时器，停止发送 PING 消息。
    _heartbeatTimer?.cancel();
    // 取消连接状态订阅。
    _connectionStateSubscription?.cancel();
    // 关闭 WebSocket 连接。
    _socket?.close();
    _socket = null;
    logger.d('$TAG WebSocket disconnected manually.');
  }

  // /// 重连逻辑（限次数）
  // void _reconnect() {
  //   if (_currentAttempts >= _reconnectAttempts) {
  //     logger.e('$TAG Reached max reconnect attempts.');
  //     return;
  //   }
  //   _currentAttempts++;
  //   logger.d(
  //       '$TAG Attempting to reconnect... ($_currentAttempts/$_reconnectAttempts)');
  //   Future.delayed(const Duration(seconds: 2), () => connectIM());
  // }
  /// 重连逻辑（无限次数）
  void _reconnect() {
    _currentAttempts++;
    logger.d(
        '$TAG Attempting to reconnect... ($_currentAttempts/) next _calculateStep = $_calculateStep');
    Future.delayed(Duration(seconds: _calculateStep), () => connectIM());
  }

  ///计算下一次重连时间
  int get _calculateStep {
    var delayTime = _currentAttempts * _retryStepSecond;
    return min(delayTime, _maxStepSecond);
  }

  /// 消息发送
  void sendMessage(
      {required int to,
      required String content,
      SendType type = SendType.CHAT,
      MsgContentType? contentType = MsgContentType.text,
      Function? canSend}) {
    final model = ImMessageHelper.buildSendMessageEntity(
        to: to, content: content, contentType: contentType);
    var wrapJson = ImMessageHelper.wrapJson(model);

    var connectionState = _socket?.connection.state;
    var imStatus = ImStatus.mapping(connectionState?.hashCode ?? 0);
    logger.d("$TAG  连接状态：$imStatus");
    if (imStatus == ImStatus.connected) {
      canSend?.call();
      _socket?.send(wrapJson);
      // 本地立即存储并刷新
      _dispatchBusinessMessage(model);
    } else {
      showToast("网络不稳定，请稍后再试");
      _reconnect();
    }
  }

  /// 构建消息模型
  IMMessageModel buildSendMessageEntity(
      {required int to,
      required String content,
      MsgContentType? contentType = MsgContentType.text}) {
    final me = Get.find<UserService>().user;
    final t = DateTime.now().millisecondsSinceEpoch;
    final messageId = md5.convert(utf8.encode('$t')).toString();
    final model = IMMessageModel(
      fromHeadImage: me.logo,
      fromNickName: me.nickName,
      msgContent: content,
      fromId: me.userId,
      toId: to,
      msgId: messageId,
      contentType: contentType?.type ?? MsgContentType.text.type,
      msgDate: t,
    );

    return model;
  }

  /// 构建机器人消息模型
  IMMessageModel buildBotMessageEntity() {
    final me = Get.find<UserService>().user;
    final t = DateTime.now().millisecondsSinceEpoch;
    final messageId = md5.convert(utf8.encode('$t')).toString();
    final model = IMMessageModel(
      fromHeadImage: me.logo,
      fromNickName: me.nickName,
      fromId: me.userId,
      msgId: messageId,
      msgDate: t,
    );

    return model;
  }

  ///处理通知消息
  void _handleNoticeMsg(IMMessageModel mode, String? type) {
    Get.find<NoticeService>().dispatchNoticeMsg(mode, type);
  }
}
