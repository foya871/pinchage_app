import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/components/no_more/no_data_list_view.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/logger.dart';

import '../../../../components/image_view.dart';
import '../../../../components/text_view.dart';
import '../../../../generate/app_image_path.dart';
import '../../../../http/api/api.dart';
import '../../../../model/discovery/winner_bet_model.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../championship_controller.dart';
import 'cell_betlist.dart';

class ChampionshipCellController extends GetxController {
  final SessionType type;
  final WinnerBetModel model;
  ChampionshipCellController({required this.type, required this.model});
  final betAmount = 0.obs;
  final betAmountFocusNode = FocusNode();
  final betAmountController = TextEditingController();

  // 查询往期记录
  void queryHistoryRecord() {
    if (type == SessionType.small) {
      Get.toHistoryRecord(type: 0);
    } else if (type == SessionType.middle) {
      Get.toHistoryRecord(type: 1);
    } else if (type == SessionType.big) {
      Get.toHistoryRecord(type: 2);
    }
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
    betAmountController.text = '1';
    betAmountController.addListener(() {
      if (betAmountController.text.isEmpty) {
        betAmountController.text = '1';
      }
    });
  }

  // 获取帮助
  void goldCut() {
    int betAmount = int.parse(betAmountController.text);
    if (betAmount > 1) {
      betAmount = betAmount - 1;
      betAmountController.text = betAmount.toString();
    }
  }

  void goldAdd() {
    int betAmount = int.parse(betAmountController.text);
    if (betAmount < 100000) {
      betAmount = betAmount + 1;
      betAmountController.text = betAmount.toString();
    }
  }

  void goldBuy() {
    int betAmount = int.parse(betAmountController.text);
    SmartDialog.showLoading(msg: '投注中...');
    Api.winnerBet(
            numberId: model.numberId!,
            numberType: model.numberType!,
            price: betAmount)
        .then((value) {
      SmartDialog.dismiss();
      if (value) {
        EasyToast.show('投注成功');
        Get.find<ChampionshipController>().queryWinnerBetList();
      } else {
        EasyToast.show('投注失败');
      }
    });
  }
}
