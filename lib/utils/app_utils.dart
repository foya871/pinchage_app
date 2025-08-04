import 'package:flutter/services.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/generate/app_image_path.dart';

import '../components/easy_toast.dart';
import 'logger.dart';

abstract class AppUtils {
  ///复制到粘贴板
  static Future<bool> copyToClipboard(String content) async {
    try {
      if (content.isNotEmpty) {
        await Clipboard.setData(ClipboardData(text: content));
        showToast("复制成功");
        return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }

  ///获取粘贴板的内容
  static Future<String> paste() async {
    var clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
    return clipboardData?.text ?? '';
  }

  ///用户VIP身份：0：普通用户 2：周卡 3：月卡 4：季卡 5：年卡 6：永久卡 7:禁区月卡 8:禁区年卡
  static String getVipTypeToImagePath(int vipType) {
    String imagePath = '';
    if (vipType == 1) {
      imagePath = AppImagePath.mine_card_id_1;
    } else if (vipType == 2) {
      imagePath = AppImagePath.mine_card_id_2;
    } else if (vipType == 3) {
      imagePath = AppImagePath.mine_card_id_3;
    } else if (vipType == 4) {
      imagePath = AppImagePath.mine_card_id_4;
    } else if (vipType == 5) {
      imagePath = AppImagePath.mine_card_id_5;
    } else if (vipType == 7) {
      imagePath = AppImagePath.mine_card_id_7;
    }
    return imagePath;
  }

  static String queryPrivateType(int privateType) {
    if (privateType == 1) {
      return '楼凤';
    } else if (privateType == 2) {
      return '外围';
    } else if (privateType == 3) {
      return '兼职';
    } else if (privateType == 4) {
      return '包养';
    } else if (privateType == 5) {
      return '会所';
    } else {
      return '男同';
    }
  }

  /// 查询剩余时间
  static String queryRemainingTime(String endTime) {
    final date = DateTime.tryParse(endTime);
    if (date == null) return '';
    final now = DateTime.now();
    final difference = date.difference(now);
    // 提取天、时、分
    int days = difference.inDays;
    int remainingHours = difference.inHours % 24;
    int remainingMinutes = difference.inMinutes % 60;
    return '$days天$remainingHours小时$remainingMinutes分';
  }
}
