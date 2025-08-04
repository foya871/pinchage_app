import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/base_page/base_loading_widget.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/enum.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../components/text_view.dart';
import '../../../utils/color.dart';
import 'championship_cell/championship_cell_view.dart';
import 'championship_controller.dart';

class ChampionshipPage extends StatelessWidget {
  ChampionshipPage({super.key});

  final ChampionshipController controller = Get.put(ChampionshipController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChampionshipController>(
      init: controller,
      builder: (controller) {
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            iconTheme: const IconThemeData(color: COLOR.white),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
          body: SingleChildScrollView(
              child: Stack(
            children: [
              ImageView(
                  src: AppImagePath.discovery_championship_bg,
                  width: 400.w,
                  fit: BoxFit.fill),
              Positioned(
                top: 109.w + kToolbarHeight,
                right: 0,
                child: ImageView(
                        src: AppImagePath.discovery_championship_play_btn,
                        width: 75.w,
                        height: 30.w,
                        fit: BoxFit.contain)
                    .onOpaqueTap(() => _playIntroduction()),
              ),
              Visibility(
                  visible: controller.winnerNickName.isNotEmpty,
                  child: Positioned(
                      top: 109.w + kToolbarHeight + 92.w,
                      left: 26.w,
                      width: 348.w,
                      height: 38.w,
                      child: AppBgView(
                        imagePath: AppImagePath.discovery_other_tip_bg,
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextView(
                              text: '恭喜【${controller.winnerNickName}】抽中',
                              color: COLOR.white,
                              fontSize: 13.w,
                              fontWeight: FontWeight.w600,
                            ).marginOnly(right: 4.w),
                            TextView(
                              text: controller.winnerType,
                              color: COLOR.color_F7BB78,
                              fontSize: 13.w,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ))),
              controller.winnerBetList.isEmpty
                  ? const BaseLoadingWidget()
                  : Positioned(
                      top: 290.w + kToolbarHeight,
                      left: 0,
                      right: 0,
                      child: SizedBox(
                          height: 472.w,
                          child: CarouselSlider(
                              items: [
                                ChampionshipCellPage(
                                    type: SessionType.small,
                                    model: controller.winnerBetList[0]),
                                ChampionshipCellPage(
                                    type: SessionType.middle,
                                    model: controller.winnerBetList[1]),
                                ChampionshipCellPage(
                                    type: SessionType.big,
                                    model: controller.winnerBetList[2]),
                              ],
                              options: CarouselOptions(
                                autoPlay: false,
                                aspectRatio: 306 / 472,
                                viewportFraction: 0.8,
                                onPageChanged: (index, reason) {
                                  controller.getWinnerType(index);
                                },
                              ))).marginOnly(
                          bottom: kBottomNavigationBarHeight + 50.w),
                    )
            ],
          )),
        );
      },
    );
  }

  void _playIntroduction() {
    Get.dialog(Center(
      child: Container(
        width: 330.w,
        height: 303.w,
        padding: EdgeInsets.only(
          left: 21.w,
          right: 21.w,
          top: 22.w,
          bottom: 22.w,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.w),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 30.w,
                  height: 30.w,
                ),
                TextView(
                  text: '玩法说明',
                  color: COLOR.color_333333,
                  fontSize: 18.w,
                  fontWeight: FontWeight.w600,
                ),
                ImageView(
                  src: AppImagePath.discovery_signin_close,
                  width: 30.w,
                  height: 30.w,
                ).onOpaqueTap(
                  () {
                    Get.back();
                  },
                ),
              ],
            ).marginOnly(bottom: 22.w),
            TextView(
              text:
                  '1：小圈/中圈/大圈，独立进行投注抽奖\n2：中奖概率=投入金币/本期累积金币\n3：每场达到目标金额后，系统将根据每个参与用户中奖概率抽取一位幸运儿，根据您的喜好平台为你安排嫩妹服务。中奖用户请在APP联系客服为您安排',
              color: COLOR.color_333333,
              fontSize: 16.w,
              fontWeight: FontWeight.w400,
            ),
            const Spacer(),
            Container(
              width: 182.w,
              height: 44.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: COLOR.color_c74e42,
                borderRadius: BorderRadius.circular(22.w),
              ),
              child: TextView(
                text: '我知道了',
                color: Colors.white,
                fontSize: 15.w,
                fontWeight: FontWeight.w500,
              ),
            ).onOpaqueTap(
              () {
                Get.back();
              },
            ),
          ],
        ),
      ),
    ));
  }
}
