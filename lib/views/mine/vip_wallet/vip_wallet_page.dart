import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/pay/model/gold_model.dart';
import 'package:pinchage_app/components/pay/model/vip_model.dart';
import 'package:pinchage_app/components/pay/pay_enum.dart';
import 'package:pinchage_app/components/pay/pay_page.dart';
import 'package:pinchage_app/components/tab_bar/taste_tea_tab_bar.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/vip_wallet/vip_wallet_page_controller.dart';

class VipWalletPage extends GetView<VipWalletPageController> {
  const VipWalletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBgView(
        width: double.infinity,
        height: double.infinity,
        imagePath: AppImagePath.mine_vip_bg,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: _buildAppBarView(),
          body: TabBarView(
            controller: controller.tabController,
            children: [
              _buildVipView(),
              _buildGoldView(),
            ],
          ),
        ));
  }

  _buildAppBarView() {
    return AppBar(
      iconTheme: const IconThemeData(color: Colors.white),
      title: TasteTeaTabBar(
        tabStrings: controller.tabs,
        imagePath: AppImagePath.mine_vip_tabbar_bg,
        imageWidth: 120.w,
        imageHeight: 30.w,
        labelColor: COLOR.white,
        tabAlignment: TabAlignment.center,
        unselectedLabelColor: COLOR.white.withValues(alpha: 0.7),
        controller: controller.tabController,
      ),
      actions: [
        TextView(
          text: '充值记录',
          color: Colors.white,
          fontSize: 14.w,
        ).onOpaqueTap(() => Get.toNamed(Routes.mineRechargeRecord)),
        16.horizontalSpace,
      ],
    );
  }

  _buildVipView() {
    return Obx(() => ListView.separated(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.w),
          itemCount: controller.vipList.length,
          itemBuilder: (context, index) {
            final item = controller.vipList[index];
            return _buildVipItemView(item, index);
          },
          separatorBuilder: (context, index) => 15.verticalSpace,
        ));
  }

  _buildVipItemView(VipModel item, int index) {
    return SizedBox(
      height: 150.w,
      child: Stack(
        children: [
          AppBgView(
            imagePath: controller.getCardImagePath(item.cardType ?? 0),
            fit: BoxFit.cover,
            alignment: Alignment.bottomLeft,
            padding: EdgeInsets.only(left: 19.w, bottom: 7.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                42.w.verticalSpaceFromWidth,
                Expanded(
                  child: TextView(
                    text: item.desc ?? '',
                    color: COLOR.color_ffe4bc,
                    fontSize: 12.w,
                  ),
                ),
                Row(
                  children: [
                    TextView(
                      text: '¥${item.disPrice ?? 0}',
                      fontSize: 24.w,
                      color: COLOR.color_ffe4bc,
                    ),
                    14.horizontalSpace,
                    TextView(
                      text: '原价¥${item.price ?? 0}',
                      fontSize: 14.w,
                      color: COLOR.color_ffe4bc.withValues(alpha: 0.7),
                      decoration: TextDecoration.lineThrough,
                      decorationColor:
                          COLOR.color_ffe4bc.withValues(alpha: 0.7),
                    ),
                  ],
                ),
              ],
            ),
            onTap: () {
              Get.bottomSheet(
                isScrollControlled: true,
                backgroundColor: COLOR.white,
                PayPage(
                  amount: (item.disPrice ?? 0).toDouble(),
                  payId: item.cardId ?? 0,
                  purType: PurTypeEnum.vip,
                  payType: item.types ?? [],
                ),
              );
            },
          ),
          if ((item.expiredTime ?? 0) > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Obx(() => AppBgView(
                    imagePath: AppImagePath.mine_vip_time_bg,
                    height: 24.w,
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    text: '倒计时${controller.countdowns[index]}',
                    textColor: COLOR.white,
                    textSize: 12.w,
                  )),
            ),
        ],
      ),
    );
  }

  _buildGoldView() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGoldInfoView(),
          15.verticalSpace,
          TextView(
            text: '充值金额',
            fontSize: 17.w,
            color: COLOR.white,
            fontWeight: FontWeight.w500,
          ),
          10.verticalSpace,
          Obx(
            () => GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: controller.goldList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 10.w,
                crossAxisSpacing: 10.w,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (BuildContext context, int index) {
                final item = controller.goldList[index];
                return _buildGoldItemView(item);
              },
            ),
          ),
        ],
      ),
    );
  }

  _buildGoldInfoView() {
    return AppBgView(
      backgroundColor: COLOR.white,
      radius: 12.w,
      padding: EdgeInsets.symmetric(horizontal: 22.w),
      child: Column(
        children: [
          24.verticalSpace,
          Obx(() => Row(
                children: [
                  Expanded(
                    child: _buildGoldInfoItemView(
                        '人民币余额(元)', controller.userService.assets.bala ?? 0),
                  ),
                  Container(
                    width: 1.w,
                    color: COLOR.color_B5B5B5,
                  ),
                  Expanded(
                    child: _buildGoldInfoItemView(
                        '金币余额', controller.userService.assets.gold ?? 0),
                  ),
                ],
              )),
          15.verticalSpace,
          Row(
            children: [
              Expanded(
                  child: _buildGoldInfoItemButtonView(
                '提现',
                () => Get.toNamed(Routes.promotionWithdrawal),
              )),
              Expanded(
                  child: _buildGoldInfoItemButtonView(
                '我的收益',
                () {
                  Get.toNamed(Routes.mineIncomeList);
                },
              )),
            ],
          ),
          20.verticalSpace,
        ],
      ),
    );
  }

  _buildGoldInfoItemView(String title, double balance) {
    return Column(
      children: [
        TextView(
          text: title,
          fontSize: 14.w,
          color: COLOR.color_333333,
        ),
        5.verticalSpace,
        TextView(
          text: '$balance',
          fontSize: 30.w,
          fontWeight: FontWeight.w600,
          color: COLOR.themeSelectedColor,
        ),
      ],
    );
  }

  _buildGoldInfoItemButtonView(String title, Function() onTap) {
    return AppBgView(
      height: 34.w,
      imagePath: AppImagePath.mine_vip_tabbar_bg,
      text: title,
      textSize: 16.w,
      textColor: COLOR.white,
      onTap: onTap,
    );
  }

  _buildGoldItemView(GoldModel item) {
    return AppBgView(
      radius: 8.w,
      backgroundColor: COLOR.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ImageView(
                src: AppImagePath.mine_vip_icon_gold,
                width: 20.w,
                height: 20.w,
              ),
              3.horizontalSpace,
              TextView(
                text: '${item.goldNum ?? 0}金币',
                fontSize: 18.w,
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          8.verticalSpace,
          TextView(
            text: '¥${item.price ?? 0}',
            fontSize: 18.w,
            color: COLOR.color_999999,
          ),
        ],
      ),
      onTap: () {
        Get.bottomSheet(
          isScrollControlled: true,
          backgroundColor: COLOR.white,
          PayPage(
            amount: (item.price ?? 0).toDouble(),
            payId: item.goldId ?? 0,
            purType: PurTypeEnum.gold,
            payType: item.types ?? [],
          ),
        );
      },
    );
  }
}
