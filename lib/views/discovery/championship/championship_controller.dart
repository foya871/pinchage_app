import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/logger.dart';

import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/discovery/winner_bet_model.dart';
import '../../../utils/color.dart';

class ChampionshipController extends GetxController {
  // 查询往期记录

  List<WinnerBetModel> winnerBetList = [];

  LastWinnerModel? smallWinner;
  LastWinnerModel? middleWinner;
  LastWinnerModel? bigWinner;

  String winnerType = '';
  String winnerNickName = '';
  int currentIndex = 0;

  @override
  void onInit() {
    super.onInit();
    queryWinnerBetList();
    queryLastWinner();
  }

  void queryWinnerBetList() {
    Api.getWinnerList().then((value) {
      winnerBetList = value;
      update();
    });
  }

  queryLastWinner() {
    Api.getWinnerLastWinInfo().then((value) {
      if (value.isNotEmpty) {
        smallWinner = value.firstWhere((element) => element.numberType == 1);
        middleWinner = value.firstWhere((element) => element.numberType == 2);
        bigWinner = value.firstWhere((element) => element.numberType == 3);
        getWinnerType(currentIndex);
      }
    });
  }

  getWinnerType(int numberType) {
    currentIndex = numberType;
    switch (numberType) {
      case 0:
        if (smallWinner != null) {
          winnerType = '小圈场';
          winnerNickName = smallWinner!.nickName ?? '';
        }
      case 1:
        if (middleWinner != null) {
          winnerType = '中圈场';
          winnerNickName = middleWinner!.nickName ?? '';
        }
      case 2:
        if (bigWinner != null) {
          winnerType = '大圈场';
          winnerNickName = bigWinner!.nickName ?? '';
        }
    }
    update();
  }
}
