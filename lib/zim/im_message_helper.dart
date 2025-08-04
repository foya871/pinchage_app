import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pinchage_app/http/api/api.dart';

import '../model/meet/meet_user_detail_model.dart';
import '../services/user_service.dart';
import '../utils/logger.dart';
import 'im_enum.dart';
import 'im_message_model.dart';

class ImMessageHelper {
  static const TAG = "ImMessageHelper";

  static const prefixMsg = "chatMsg";

  //获取CDN
  static void getCdn() async {
    await Api.getQnCdn();
  }

  //要求目标json样式：420['CHAT',{...}]
  //通过枚举绑定后：type.type['type.name',{...}]
  static String wrapJson(IMMessageModel model,
      {SendType type = SendType.CHAT}) {
    final targetJson = jsonEncode({prefixMsg: model.toJson()});
    var wrapperJson = '${type.type}["${type.name}",$targetJson]';
    logger.d('$TAG send message: >>>>> $json');
    logger.d('$TAG send message: >>>>> $wrapperJson');
    return wrapperJson;
  }

  /// 构建消息模型
  static IMMessageModel buildSendMessageEntity(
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
    logger.d('$TAG buildSendMessageEntity: >>>>> $model');
    return model;
  }

  static String getCardContent(IMContentModel meetingModel) {
    return jsonEncode(meetingModel.toJson());
  }

  static IMContentModel transContent(String content) {
    return IMContentModel.fromJson(
        json.decode(content) as Map<String, dynamic>);
  }

  static String getImgContent() {
    getCdn();
    return "";
  }

  static String assembleContent(MeetUserDetailModel model) {
    StringBuffer sb = StringBuffer();
    //private Integer type = 1; 类型：1-约炮 2-裸聊
    // 首先根据这个字段判断是否是裸聊，如果是裸聊就取timePrice，否则取price、nightPrice显示
    // "timePrice": {
    //       "30": 200,
    //       "90": 500
    //     },
    if ((model.price ?? 0) > 0) {
      sb.write("${model.price}/次");
    }

    if (model.type == 1) {
      if ((model.nightPrice ?? 0) > 0) {
        sb.write(" ");
        sb.write("${model.nightPrice}/包夜");
      }
    } else {
      if (model.timePrice != null && (model.timePrice?.isNotEmpty) == true) {
        var time = model.timePrice!.keys.first;
        var price = model.timePrice!.values.first;
        sb.write(" ");
        sb.write("$price/$time分钟");
      }
    }
    return sb.toString();
  }
}
