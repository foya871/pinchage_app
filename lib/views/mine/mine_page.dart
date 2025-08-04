import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/utils.dart';
import 'package:tuple/tuple.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../components/app_bg_view.dart';
import '../../components/image_view.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import 'mine_page_controller.dart';

class MinePage extends GetView<MinePageController> {
  const MinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.scaffoldBg,
      body: VisibilityDetector(
        key: UniqueKey(),
        onVisibilityChanged: (info) {
          if (info.visibleFraction == 1.0) {
            controller.userService.updateAll();
          }
        },
        child: Column(
          children: [
            Expanded(child: _buildView()),
          ],
        ),
      ),
    );
  }

  _buildView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeadView(),

          10.verticalSpace,
          //
          //火爆活动
          _buildCenterView(),
          8.verticalSpace,
          Obx((){
            if (controller.hasActivity.value) {
              return ImageView(
                src: controller.activityList.value[0].coverPicture ?? '',
                width: 0.95.sw,
                borderRadius: BorderRadius.circular(12.w),
                height: 120.w,
              ).onOpaqueTap(() {
                ///跳转
                final model = controller.activityList.value[0];
                jumpExternalAddress(model.actUrl ?? '', null);
              });
            }
            return const SizedBox.shrink();
          }),
          buildLeftTitle(),
          _buildBottomView()
        ],
      ),
    );
  }

  Widget _buildHeadView() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        children: [
          AppBgView(
            height: 76.w,
            fit: BoxFit.fitWidth,
            imagePath: AppImagePath.mine_mine_top_bg,
            child: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: COLOR.transparent,
              shadowColor: COLOR.transparent,
              actions: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ImageView(
                        src: AppImagePath.mine_mine_message_icon,
                        width: 22.w,
                        height: 22.w),
                    6.horizontalSpace,
                    Text(
                      "消息",
                      style:
                          TextStyle(fontSize: 12.sp, color: COLOR.color_333333),
                    )
                  ],
                ).onOpaqueTap(() => controller.onClick("消息中心")),
                12.horizontalSpace,
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ImageView(
                        src: AppImagePath.mine_mine_setting_icon,
                        width: 22.w,
                        height: 22.w),
                    6.horizontalSpace,
                    Text(
                      "设置",
                      style:
                          TextStyle(fontSize: 12.sp, color: COLOR.color_333333),
                    )
                  ],
                ).onOpaqueTap(() {
                  Get.toNamed(Routes.settingpage);
                }),
              ],
            ),
          ),
          9.verticalSpace,

          ///用户信息
          _buildUserInfoView(),
          15.verticalSpace,

          ///VIP
          Obx(() => AppBgView(
                width: double.infinity,
                height: 76.w,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                imagePath: controller.userService.isVIP
                    ? AppImagePath.mine_mine_vip_icon
                    : AppImagePath.mine_mine_vip_icon,
                fit: BoxFit.fill,
                onTap: () => controller.onClick("VIP"),
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 65.w, top: 28.w),
                      child: TextView(
                        text: controller.userService.isVIP
                            ? '到期时间:${Utils.dateFmt(controller.userService.user.expiredVip ?? '')}'
                            : "开通会员享受尊享权益",
                        fontSize: 12.sp,
                        color: COLOR.white,
                        fontWeight: FontWeight.w700,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    ImageView(
                        width: 105.w,
                        height: 31.w,
                        src: controller.userService.isVIP
                            ? AppImagePath.mine_mine_icon_up_vip
                            : AppImagePath.mine_mine_icon_make_vip)
                  ],
                ),
              )),
          10.verticalSpace,

          ///金币、分享、AI
          Row(
            children: [
              _buildTopItemView(
                  "充值", AppImagePath.mine_mine_my_wallet, "余额:100000"),
              12.horizontalSpace,
              _buildTopItemView(
                  "分享", AppImagePath.mine_mine_tuiguang_icon, "福利满满"),
            ],
          ),
          10.verticalSpace,
        ],
      ),
    );
  }

  ///用户信息
  _buildUserInfoView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ///头像、昵称、ID
        Row(
          children: [
            Obx(() => ImageView(
                  src: "${controller.userService.user.logo}",
                  width: 70.w,
                  height: 70.w,
                  borderRadius: BorderRadius.circular(8.w),
                  defaultPlace: AppImagePath.app_default_avatar,
                )),
            10.horizontalSpace,
            Expanded(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Obx(() => TextView(
                          text:
                              controller.userService.user.nickName ?? '游客0000',
                          fontSize: 16.w,
                          color: COLOR.color_333333,
                          fontWeight: FontWeight.w500,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )),
                    5.horizontalSpace,
                  ],
                ),
              ],
            )),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ImageView(
                  src: AppImagePath.home_record_arrow,
                  width: 12.w,
                ),
              ],
            ).onOpaqueTap(() => Get.toNamed(Routes.login)),
          ],
        ).onOpaqueTap(() => controller.onClick("编辑资料")),
        10.verticalSpace,
        SizedBox(
          width: 200.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buildHeadTitle(
                  Utils.numFmt(controller.userService.user.dynNum ?? 0), "发布",
                  () {
                controller.onClick("发布");
              }),
              buildHeadTitle(
                  Utils.numFmt(controller.userService.user.ua ?? 0), "关注", () {
                controller.onClick("关注");
              }),
              buildHeadTitle(
                  Utils.numFmt(controller.userService.user.bu ?? 0), "粉丝", () {
                controller.onClick("粉丝");
              }),
              buildHeadTitle(
                  Utils.numFmt(controller.userService.user.favoritesNum ?? 0),
                  "收藏", () {
                controller.onClick("收藏");
              }),
            ],
          ),
        )
      ],
    );
  }

  _buildTopItemView(String title, String path, String text) {
    return Expanded(
      child: AppBgView(
        height: 65.w,
        imagePath: path,
        fit: BoxFit.fill,
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.only(left: title == "充值" ? 8.w : 15.w, top: 5.w),
        textColor: COLOR.white,
        textSize: 10.sp,
        onTap: () => controller.onClick(title),
      ),
    );
  }

  ///我的收藏、历史记录、我的购买、我的关注
  _buildCenterView() {
    return Container(
      height: 20.w,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "火爆活动",
            style: TextStyle(
                fontSize: 14.sp,
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "查看全部",
                style: TextStyle(fontSize: 12.sp, color: COLOR.color_999999),
              ),
              Icon(
                Icons.keyboard_arrow_right_rounded,
                size: 16.w,
                color: Colors.grey,
              )
            ],
          ).onOpaqueTap(() => controller.onClick("活动中心")),
        ],
      ),
    );
  }

  _buildBottomView() {
    return GetBuilder<MinePageController>(
        id: "mineList",
        builder: (controller) {
          return AppBgView(
            child: ListView.separated(
              padding: EdgeInsets.only(top: 10.w),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.list2.length,
              itemBuilder: (context, index) {
                final item = controller.list2[index];
                return _buildBottomItemView(item);
              },
              separatorBuilder: (context, index) => Container(
                color: COLOR.white.withValues(alpha: 0.1),
                height: 1,
              ),
            ),
          );
        });
  }

  _buildBottomItemView(Tuple2 item) {
    return Container(
      height: 40.w,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              ImageView(
                src: "${item.item1}",
                // color: const Color(0xFFEE6529),
                width: 26.w,
                height: 26.w,
              ),
              // .onOpaqueTap(() => controller.onClick("消息中心")),
              4.horizontalSpace,
              Text(
                item.item2,
                style: TextStyle(
                    fontSize: 14.sp,
                    color: COLOR.color_333333,
                    fontWeight: FontWeight.w400),
              )
            ],
          ),
          Image.asset(AppImagePath.mine_ic_arrow_right,
              width: 24.w, height: 24.w)
          // Icon(
          //   Icons.arrow_right,
          //   size: 32.w,
          //   color: Colors.grey,
          // )
        ],
      ),
    ).onOpaqueTap(() => controller.onClick(item.item2));
  }

  buildHeadTitle(String number, String title, Function fn) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          number,
          style: TextStyle(fontSize: 12.sp, color: COLOR.color_999999),
        ),
        4.horizontalSpace,
        Text(
          title,
          style: TextStyle(fontSize: 12.sp, color: COLOR.color_999999),
        ),
      ],
    ).onOpaqueTap(() {
      fn();
    });
  }

  buildLeftTitle() {
    return Container(
      padding: EdgeInsets.only(left: 12.w, top: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            "其他服务",
            style: TextStyle(
                fontSize: 14.sp,
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
