import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/promotion/invite_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/promotion/promotion_controller.dart';
import 'package:pinchage_app/views/promotion/views/promotion_publish_type_dialog.dart';

class PromotionPage extends StatelessWidget {
  PromotionPage({super.key});
  final PromotionController controller = Get.find();

  Widget _buildUser() {
    final UserService userService = Get.find();
    return AppBgView(
      imagePath: AppImagePath.promotion_user_back,
      width: 368.w,
      height: 80.w,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ImageView(
            src: AppImagePath.app_default_avatar,
            width: 54.w,
            height: 54.w,
          ),
          8.w.horizontalSpace,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: userService.user.nickName ?? "",
                color: Colors.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
              TextView(
                text: "UID: ${userService.user.userId}",
                color: Colors.white,
                fontSize: 12.w,
              ),
            ],
          ),
          const Spacer(),
          ImageView(
            src: AppImagePath.promotion_publish,
            width: 96.w,
            height: 38.w,
          ).onOpaqueTap(() {
            PromotionPublishTypeDialog().show();
          })
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    return Row(
      children: [
        Column(
          children: [
            _buildStatisticsItem(
              "总共邀请注册人数 >",
              "${controller.stat.value?.inviteUserNum ?? 0}",
            ).onOpaqueTap(() {
              Get.toNamed(Routes.promotionInvitedRecords);
            }),
            8.w.verticalSpaceFromWidth,
            _buildStatisticsItem(
              "总共获得积分 >",
              "${controller.stat.value?.remainingIntegral ?? 0}",
            ).onOpaqueTap(() {
              Get.toNamed(Routes.promotionInvitedRecords);
            }),
          ],
        ),
        7.w.horizontalSpace,
        Column(
          children: [
            _buildStatisticsItem(
              "总共获得金币 >",
              "${controller.stat.value?.gold ?? 0}",
            ).onOpaqueTap(() {
              Get.toNamed(Routes.promotionGoldRecordsPage);
            }),
            8.w.verticalSpaceFromWidth,
            _buildStatisticsItem(
              "总共邀请用户佣金 >",
              "${controller.stat.value?.brokerage ?? 0}",
            ).onOpaqueTap(() {
              Get.toNamed(Routes.promotionInvitedRecords);
            }),
          ],
        )
      ],
    );
  }

  Widget _buildStatisticsItem(String title, String value) {
    return AppBgView(
      imagePath: AppImagePath.promotion_statistics_back,
      width: 180.w,
      height: 60.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextView(
            text: title,
            color: COLOR.color_666666,
            fontSize: 12.w,
          ),
          TextView(
            text: value,
            color: COLOR.color_333333,
            fontSize: 18.w,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }

  Widget _buildPointsUsage() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            ImageView(
              src: AppImagePath.promotion_action_back,
              width: 130.w,
              height: 34.w,
            ),
            TextView(
              text: "立即提现",
              color: (Colors.white),
              fontSize: 16.w,
              fontWeight: FontWeight.w900,
            ),
          ],
        ).onOpaqueTap(() {
          Get.toNamed(Routes.promotionWithdrawal);
        }),
        Stack(
          alignment: Alignment.center,
          children: [
            ImageView(
              src: AppImagePath.promotion_action_back,
              width: 130.w,
              height: 34.w,
            ),
            TextView(
              text: "立即兑换",
              color: (Colors.white),
              fontSize: 16.w,
              fontWeight: FontWeight.w900,
            ),
          ],
        ).onOpaqueTap(() {
          Get.toNamed(Routes.promotionWithdrawal);
        }),
      ],
    ).paddingHorizontal(21.w);
  }

  _buildInvitedsItem(InviteModel invite, bool isInvited) {
    final richStyle = TextStyle(
      color: COLOR.color_C74E42,
      fontSize: 12.w,
    );

    final invited = invite.fromNickName ?? '';
    final title = invite.title ?? '';
    final amount = "${invite.amount ?? 0}";
    final text = isInvited
        ? "刚刚 $invited 邀请 $title 注册成功并奖励"
        : "刚刚 $invited 解锁 $title 获得$amount金币";

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      height: 32.w,
      alignment: Alignment.centerLeft,
      child: EasyRichText(
        text,
        defaultStyle: TextStyle(
          color: COLOR.color_333333,
          fontSize: 12.w,
        ),
        patternList: [
          EasyRichTextPattern(
            targetString: invited,
            style: richStyle,
            hasSpecialCharacters: true,
          ),
          EasyRichTextPattern(
            targetString: title,
            style: richStyle,
            hasSpecialCharacters: true,
          ),
          if (!isInvited)
            EasyRichTextPattern(
              targetString: amount,
              style: richStyle,
              hasSpecialCharacters: true,
            ),
        ],
      ),
    );
  }

  Widget _buildScrollableList({
    required String title,
    required List<InviteModel> items,
    required bool isInvited,
    required ScrollController scrollController,
  }) {
    return AppBgView(
      alignment: Alignment.topCenter,
      width: 386.w,
      constraints: BoxConstraints(maxHeight: 311.w),
      imagePath: AppImagePath.promotion_record_back,
      padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 13.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              ImageView(
                src: AppImagePath.promotion_record_title_back,
                width: 140.w,
                height: 10.w,
              ),
              TextView(
                text: title,
                color: COLOR.color_333333,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              )
            ],
          ),
          11.w.verticalSpaceFromWidth,
          Expanded(
            child: items.isEmpty
                ? const NoData()
                : SingleChildScrollView(
                    controller: scrollController,
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        ...List.generate(items.length, (index) {
                          return Column(
                            children: [
                              _buildInvitedsItem(items[index], isInvited),
                              if (index < items.length - 1)
                                ImageView(
                                  src: AppImagePath.promotion_dash,
                                  height: 1.w,
                                ),
                            ],
                          );
                        }),
                        ...List.generate(items.length, (index) {
                          return Column(
                            children: [
                              _buildInvitedsItem(items[index], isInvited),
                              if (index < items.length - 1)
                                ImageView(
                                  src: AppImagePath.promotion_dash,
                                  height: 1.w,
                                ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
          )
        ],
      ),
    );
  }

  Widget _buildInviteds() {
    return _buildScrollableList(
      title: "最新邀请",
      items: controller.invites,
      isInvited: true,
      scrollController: controller.invitedsScrollController,
    );
  }

  Widget _buildGold() {
    return _buildScrollableList(
      title: "金币收益",
      items: controller.golds,
      isInvited: false,
      scrollController: controller.goldScrollController,
    );
  }

  Widget _buildDescrption() {
    final PromotionController promotionController = Get.find();

    return AppBgView(
      alignment: Alignment.topCenter,
      width: 386.w,
      height: 360.w,
      imagePath: AppImagePath.promotion_record_back,
      padding: EdgeInsets.symmetric(vertical: 10.w, horizontal: 13.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 4.w,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              ImageView(
                src: AppImagePath.promotion_record_title_back,
                width: 140.w,
                height: 10.w,
              ),
              TextView(
                text: "邀请说明",
                color: COLOR.color_333333,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              )
            ],
          ),
          ...promotionController.descriptions.map(
            (e) {
              return TextView(
                text: e,
                color: COLOR.color_333333,
                fontSize: 12.w,
              );
            },
          )..toList,
          5.w.verticalSpaceFromWidth,
          EasyButton(
            "代理详情推广咨询",
            width: 216.w,
            height: 36.w,
            backgroundColor: COLOR.color_C74E42,
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 13.w,
            ),
            borderRadius: BorderRadius.circular(36.w / 2),
            onTap: () {
              Get.toCertifition(type: 3);
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: ImageView(
          src: AppImagePath.promotion_title,
          width: 87.w,
          height: 32.w,
        ),
        flexibleSpace: ImageView(
          src: AppImagePath.app_default_nav_back,
          fit: BoxFit.fill,
          height: Get.statusBarHeight / Get.pixelRatio + kToolbarHeight,
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SizedBox(height: 10.w).sliver,
          _buildUser().sliver,
          SizedBox(height: 10.w).sliver,
          _buildStatistics().sliver,
          SizedBox(height: 10.w).sliver,
          _buildPointsUsage().sliver,
          SizedBox(height: 18.w).sliver,
          _buildInviteds().sliver,
          SizedBox(height: 10.w).sliver,
          _buildGold().sliver,
          SizedBox(height: 10.w).sliver,
          _buildDescrption().sliver
        ],
      ).paddingHorizontal(16.w),
    );
  }
}
