import 'package:pinchage_app/generate/app_image_path.dart';

///ACK | CHAT | USER | NOTIFICATION | PONG | ERROR
typedef IMMessageType = String;

abstract class IMMessageTypeEnum {
  ///链接消息
  // ignore: constant_identifier_names
  static const IMMessageType CONNECT = 'CONNECT';

  ///回执
  // ignore: constant_identifier_names
  static const IMMessageType ACK = 'ACK';

  ///AI智能对话（to固定为0）
  // ignore: constant_identifier_names
  static const IMMessageType CHAT = 'CHAT';

  ///用户与用户之间消息（to为用户ID）
  // ignore: constant_identifier_names
  static const IMMessageType USER = 'USER';

  ///通知消息
  // ignore: constant_identifier_names
  static const IMMessageType NOTIFICATION = 'NOTIFICATION';

  ///心跳包（客户端每10秒发送一次，内容为"PING"字符串）
  // ignore: constant_identifier_names
  static const IMMessageType PING = 'PING';

  // ignore: constant_identifier_names
  static const IMMessageType PONG = 'PONG';

  // ignore: constant_identifier_names
  static const IMMessageType ERROR = 'ERROR';
}

typedef IMMessageStatus = String;

//消息状态
abstract class IMMessageStatusEnum {
  // ignore: constant_identifier_names
  static const IMMessageStatus SUCCESS = 'success';

  // ignore: constant_identifier_names
  static const IMMessageStatus ERROR = 'error';
}

typedef IMMessageParam = String;

abstract class IMMessageParamEnum {
  // 会话ID
  // ignore: constant_identifier_names
  static const IMMessageParam CONVERSATION_ID = 'CONVERSATION_ID';

  // 会话类型 取 IMMessageTypeEnum 默认是 IMMessageTypeEnum.CHAT
  // ignore: constant_identifier_names
  static const IMMessageParam CONVERSATION_TYPE = 'CONVERSATION_TYPE';

  // 业务ID 楼凤 id，用于获取楼凤详情，发送对应的ID
  // ignore: constant_identifier_names
  static const IMMessageParam MEETING_ID = 'MEETING_ID';

  // ignore: constant_identifier_names
  static const IMMessageParam TITLE = 'TITLE';

  // ignore: constant_identifier_namesmeet/user/dtl
  static const IMMessageParam AVATAR = 'AVATAR';
}

//映射了ConnectionState状态
enum ImStatus {
  connecting(0),
  connected(1),
  reconnecting(2),
  reconnected(3),
  disconnecting(4),
  ;

  final int status;

  const ImStatus(this.status);

  static ImStatus mapping(int? status) {
    return ImStatus.values.firstWhere((e) => e.status == status,
        orElse: () => ImStatus.disconnecting);
  }
}

enum ImNoticeType {
  // ignore: constant_identifier_names
  LIKE,
  // ignore: constant_identifier_names
  REPLY,
  // ignore: constant_identifier_names
  COMMENT,
  // ignore: constant_identifier_names
  REWARD;

  /// 将字符串转换为 ImNoticeType
  static ImNoticeType parseImNoticeType(String? value) {
    return ImNoticeType.values.firstWhere(
        (e) => e.name.toUpperCase() == value?.toUpperCase(),
        orElse: () => ImNoticeType.LIKE);
  }
}

enum IMErrorType {
  //用于次数不足，直接弹出更新
  timesNotEnough(2305);

  //预留其他字段，包括提示等
  final int errorCode;

  const IMErrorType(this.errorCode);

  //预留后续可能有的其他报错
  static IMErrorType fromCode(int? code) {
    return IMErrorType.values.firstWhere((e) => e.errorCode == code,
        orElse: () => IMErrorType.timesNotEnough);
  }
}

abstract class IMAIAttrEnum {
  // 固定名字
  // ignore: constant_identifier_names
  static const String NAME = 'AI智能伴侣 美美';

  // 固定头像
  // ignore: constant_identifier_names
  static const String AVATAR = AppImagePath.app_default_avatar;

  // 固定ID
  // ignore: constant_identifier_names
  static const int ID = 0;

  // ignore: constant_identifier_names
  static const String FIRST_MESSAGE = 'Hi，AI小美可以跟你聊任何色色的话哦！';
}

abstract class ImConst {
  // 插入时间间隔，5分钟
  // ignore: constant_identifier_names
  static const int INTERVAL_TIME = 5 * 60 * 1000;
}

/// 官方类型
enum OfficialType {
  AIBot(
      "AI智能伴侣 美美", AppImagePath.app_default_avatar, 0, "Hi，AI小美可以跟你聊任何色色的话哦！"),
  Customer("在线客服", AppImagePath.app_default_avatar, -1, "Hi，这里是在线客服！"),
  Official("官方投诉", AppImagePath.app_default_avatar, -2, "Hi，这里是官方投诉！"),
  ;

  final String name;
  final String avatar;
  final int id;
  final String firstMessage;

  const OfficialType(this.name, this.avatar, this.id, this.firstMessage);
}

enum SendType {
  CHAT(420),
  ;

  final int type;

  const SendType(this.type);
}

/// 消息内容类型：1-文本，2-图片，3-名片，4-预约下单，5-视频，6-如何下载App，7-你们软件安全吗，8-不满意可以换妹子吗，9-常见问题
enum MsgContentType {
  text(1),
  image(2),
  card(3),
  // appointment(4)
  ;

  final int type;

  const MsgContentType(this.type);

  static MsgContentType fromCode(int? code) {
    return MsgContentType.values.firstWhere((e) => e.type == code,
        orElse: () => MsgContentType.text);
  }
}

/// Socket.IO 消息类型枚举
enum SocketIOMessageType {
  open("0", true), // 0 - 握手信息
  close("1", false), // 1 - 连接关闭
  ping("2", false), // 2 - 客户端 ping
  pong("3", false), // 3 - 服务器回应 ping
  message("4", false), // 4 - 应用层消息（Socket.IO）
  connect("40", false), // 40 - Socket.IO 连接成功
  disconnect("41", false), // 41 - Socket.IO 断开连接
  event("42", true), // 42 - 事件
  ack("43", true), // 43 - ack 事件确认
  error("44", true), // 44 - 错误事件
  unknown("", true), // -1 - 未知
  ;

  final String code;
  final bool startWith;

  const SocketIOMessageType(this.code, this.startWith);

  /// 解析消息前缀对应的枚举类型
  /// 0、42、43、44 返回的是 code和消息体连接在一起
  /// 40、41、1、2、3 则是返回单独的code
  static SocketIOMessageType parse(String msg) {
    if (msg.startsWith(SocketIOMessageType.open.code)) {
      return SocketIOMessageType.open;
    }
    if (msg.startsWith(SocketIOMessageType.event.code)) {
      return SocketIOMessageType.event;
    }
    if (msg.startsWith(SocketIOMessageType.ack.code)) {
      return SocketIOMessageType.ack;
    }
    if (msg.startsWith(SocketIOMessageType.error.code)) {
      return SocketIOMessageType.error;
    }
    if (msg == SocketIOMessageType.close.code) {
      return SocketIOMessageType.close;
    }
    if (msg == SocketIOMessageType.ping.code) {
      return SocketIOMessageType.ping;
    }
    if (msg == SocketIOMessageType.pong.code) {
      return SocketIOMessageType.pong;
    }
    if (msg == SocketIOMessageType.connect.code) {
      return SocketIOMessageType.connect;
    }
    if (msg == SocketIOMessageType.disconnect.code) {
      return SocketIOMessageType.disconnect;
    }
    return SocketIOMessageType.unknown;
  }
}
