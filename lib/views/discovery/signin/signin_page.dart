import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/discovery/check_in_model.dart';
import 'package:pinchage_app/model/discovery/daily_Fit_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/routes/routes.dart';
import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import 'signin_controller.dart';

class SigninPage extends StatefulWidget {
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {
  final controller = Get.put(SigninController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SigninController>(
        assignId: true,
        builder: (_) {
          return Stack(
            children: [
              ImageView(
                src: AppImagePath.discovery_signin_bg,
                width: 400.w,
                fit: BoxFit.fill,
                // height: ScreenUtil().screenHeight,
              ),
              Scaffold(
                  backgroundColor: Colors.transparent,
                  appBar: AppBar(
                    iconTheme:
                        const IconThemeData(color: Colors.white, size: 20),
                    backgroundColor: Colors.transparent,
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        ImageView(
                          src: AppImagePath.discovery_signin_record,
                          width: 72.w,
                          height: 26.w,
                        ).onOpaqueTap(
                          () {
                            Get.toNamed(Routes.exchangeRecord);
                          },
                        ),
                        10.horizontalSpace,
                        ImageView(
                          src: AppImagePath.discovery_signin_rules,
                          width: 72.w,
                          height: 26.w,
                        ).onOpaqueTap(
                          () {
                            Get.dialog(Center(
                              child: Container(
                                width: 330.w,
                                height: 284.w,
                                padding: EdgeInsets.only(
                                    left: 16.w,
                                    right: 16.w,
                                    top: 20.w,
                                    bottom: 16.w),
                                decoration: BoxDecoration(
                                  color: COLOR.white,
                                  borderRadius: BorderRadius.circular(16.w),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: 30.w,
                                          height: 30.w,
                                        ),
                                        TextView(
                                          text: '签到规则',
                                          color: COLOR.color_333333,
                                          fontSize: 18.w,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        ImageView(
                                          src: AppImagePath
                                              .discovery_signin_close,
                                          width: 30.w,
                                          height: 30.w,
                                        ).onOpaqueTap(
                                          () {
                                            Get.back();
                                          },
                                        )
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        TextView(
                                          text: '1.每日签到积分在【积分兑换】页面使用',
                                          color: COLOR.color_333333,
                                          fontSize: 14.w,
                                          fontWeight: FontWeight.w500,
                                        ).marginOnly(bottom: 10.w, top: 15.w),
                                        TextView(
                                          text: '2.每日签到AI去衣/换脸，在AI制作页面查看',
                                          color: COLOR.color_333333,
                                          fontSize: 14.w,
                                          fontWeight: FontWeight.w500,
                                        ).marginOnly(bottom: 10.w),
                                        TextView(
                                          text: '3.每日领取到的金币自动到账',
                                          color: COLOR.color_333333,
                                          fontSize: 14.w,
                                          fontWeight: FontWeight.w500,
                                        ).marginOnly(bottom: 10.w),
                                        TextView(
                                          text: '4.每日领取到的抵扣券自动到账',
                                          color: COLOR.color_333333,
                                          fontSize: 14.w,
                                          fontWeight: FontWeight.w500,
                                        ).marginOnly(bottom: 10.w),
                                        TextView(
                                          text:
                                              '5.每日任务第二天00:00点重制任务（邀请用户注册任务不限次数）',
                                          color: COLOR.color_333333,
                                          fontSize: 14.w,
                                          fontWeight: FontWeight.w500,
                                        ).marginOnly(bottom: 10.w),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ));
                          },
                        ),
                      ],
                    ),
                  ),
                  body: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Container(
                          margin: EdgeInsets.only(left: 21.w, right: 16.w),
                          alignment: Alignment.center,
                          child: Stack(
                            children: [
                              ImageView(
                                src: AppImagePath.discovery_signin_icon_titel,
                                width: 363.w,
                                height: 202.w,
                              ),
                              Positioned(
                                bottom: 30.w,
                                child: Container(
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(AppImagePath
                                          .discovery_signin_icon_day),
                                    ),
                                  ),
                                  width: 218.w,
                                  height: 37.w,
                                  padding: EdgeInsets.only(left: 26.w),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      TextView(
                                        text: '连续签到',
                                        color: COLOR.color_ffc119,
                                        fontSize: 16.w,
                                      ),
                                      TextView(
                                        text:
                                            '${controller.checkinModel.value.checkinDays}',
                                        color: COLOR.white,
                                        fontSize: 16.w,
                                      ),
                                      TextView(
                                        text: '天',
                                        color: COLOR.color_ffc119,
                                        fontSize: 16.w,
                                      )
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Container(
                          width: 400.w,
                          // height: 564.w,
                          alignment: Alignment.topLeft,
                          padding: EdgeInsets.only(
                              bottom: 36.w, left: 35.w, right: 35.w),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  AppImagePath.discovery_signin_icon_center),
                              fit: BoxFit.fill,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                padding:
                                    EdgeInsets.only(top: 36.w, bottom: 24.w),
                                itemCount: controller.checkinModel.value
                                        .checkinResList?.length ??
                                    0,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 5,
                                  mainAxisSpacing: 10.w,
                                  crossAxisSpacing: 10.w,
                                ),
                                itemBuilder: (context, index) {
                                  return Stack(
                                    children: [
                                      Container(
                                        width: 58.w,
                                        height: 63.w,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: AssetImage(getGiftImg(
                                                controller
                                                    .checkinModel
                                                    .value
                                                    .checkinResList![index]
                                                    .checkInGifts![0]
                                                    .type!)),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        left: 0.w,
                                        right: 0.w,
                                        bottom: 0.w,
                                        child: Center(
                                          child: TextView(
                                            text: getSigninDesc(controller
                                                .checkinModel
                                                .value
                                                .checkinResList![index]),
                                            fontSize: 10.w,
                                            color: COLOR.white,
                                          ),
                                        ),
                                      ),
                                      if (index <
                                          (controller.checkinModel.value
                                                  .checkinDays ??
                                              0)) ...[
                                        Positioned(
                                            top: 0.w,
                                            left: 2.w,
                                            right: 2.w,
                                            child: ImageView(
                                              src: AppImagePath
                                                  .discovery_signin_icon_get_bg,
                                              width: 58.w,
                                              height: 46.w,
                                            )),
                                        Positioned(
                                          top: 0.w,
                                          left: 7.w,
                                          right: 7.w,
                                          child: ImageView(
                                            src: AppImagePath
                                                .discovery_signin_icon_get,
                                            width: 44.w,
                                            height: 40.w,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ]
                                    ],
                                  );
                                },
                              ),
                              Container(
                                width: 262.w,
                                height: 38.w,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color:
                                      controller.checkinModel.value.checked ==
                                              true
                                          ? COLOR.color_c74e42
                                          : COLOR.color_999999
                                              .withValues(alpha: 0.1),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(19.w)),
                                ),
                                child: TextView(
                                  text: controller.checkinModel.value.checked ==
                                          true
                                      ? '立即签到'
                                      : '已签到',
                                  color:
                                      controller.checkinModel.value.checked ==
                                              true
                                          ? COLOR.white
                                          : COLOR.color_7a6b55,
                                  fontSize: 13.w,
                                ),
                              ).onOpaqueTap(
                                () async {
                                  if (controller.checkinModel.value.checked ==
                                      true) {
                                    bool res = await controller.startSignin();
                                    if (res) {
                                      SmartDialog.showToast("签到成功");
                                      controller.getCheckin();
                                    }
                                  } else {
                                    SmartDialog.showToast("已签到");
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Container(
                          width: 366.w,
                          constraints: BoxConstraints(
                            minHeight: 329.w,
                            maxHeight: 329.w,
                          ),
                          padding: EdgeInsets.only(bottom: 13.w),
                          margin: EdgeInsets.only(
                              top: 16.w, left: 16.w, right: 16.w),
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  AppImagePath.discovery_signin_task_bg),
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(
                                () => SizedBox(
                                  height: 53.w,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Stack(
                                        children: [
                                          TextView(
                                            text: '每日任务',
                                            color: COLOR.color_333333,
                                            fontSize: 16.w,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          if (controller.currentIndex.value ==
                                              0)
                                            Positioned(
                                              bottom: -2.w,
                                              child: ImageView(
                                                src: AppImagePath
                                                    .discovery_signin_tabbar_on,
                                                width: 77.w,
                                                height: 8.w,
                                              ),
                                            )
                                        ],
                                      ).onOpaqueTap(
                                        () {
                                          controller.changeIndex(0);
                                        },
                                      ),
                                      50.horizontalSpace,
                                      Stack(
                                        children: [
                                          TextView(
                                            text: '积分兑换',
                                            color: COLOR.color_333333,
                                            fontSize: 16.w,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          if (controller.currentIndex.value ==
                                              1)
                                            Positioned(
                                              bottom: -2.w,
                                              child: ImageView(
                                                src: AppImagePath
                                                    .discovery_signin_tabbar_on,
                                                width: 77.w,
                                                height: 8.w,
                                              ),
                                            )
                                        ],
                                      ).onOpaqueTap(
                                        () {
                                          controller.changeIndex(1);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Obx(
                                  () => controller.currentIndex.value == 0
                                      ? buildTaskView()
                                      : buildExchangeView(),
                                ),
                              ),
                              Container(
                                width: 338.w,
                                height: 34.w,
                                decoration: BoxDecoration(
                                  color:
                                      COLOR.color_999999.withValues(alpha: 0.1),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(17.w)),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Stack(
                                      children: [
                                        TextView(
                                          text: "我的总积分",
                                          color: COLOR.color_333333,
                                          fontSize: 14.w,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                    TextView(
                                      text:
                                          "+${controller.userService.assets.userPoints}积分",
                                      color: COLOR.color_c74e42,
                                      fontSize: 14.w,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Container(
                          width: 400.w,
                          height: ScreenUtil().bottomBarHeight + 20.w,
                        ),
                      )
                    ],
                  ))
            ],
          );
        });
  }

  buildTaskView() {
    return ListView.builder(
      // shrinkWrap: true,
      // physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.dailyFitList.length,
      padding: EdgeInsets.only(top: 26.w),
      itemBuilder: (context, index) {
        DailyFitModel model = controller.dailyFitList[index];
        String conten = dealWithGiftList(model.checkinGiftList ?? []);
        return Container(
          padding: EdgeInsets.only(left: 13.w, right: 13.w),
          margin: EdgeInsets.only(bottom: 24.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextView(
                text: model.dailyBenefitName ?? '',
                color: COLOR.color_333333,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ),
              Container(
                padding: EdgeInsets.only(left: 10.w, right: 10.w),
                height: 32.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: model.status == 2
                      ? COLOR.color_7a6b55
                      : model.whetherStatus == 1
                          ? COLOR.color_999999.withValues(alpha: 0.1)
                          : COLOR.color_c74e42,
                  borderRadius: BorderRadius.all(Radius.circular(16.w)),
                ),
                child: TextView(
                  text: conten,
                  color: model.status == 2
                      ? COLOR.color_7a6b55
                      : model.whetherStatus == 1
                          ? COLOR.color_c74e42
                          : COLOR.white,
                  fontSize: 13.w,
                ),
              )
            ],
          ),
        );
      },
    );
  }

  buildExchangeView() {
    return ListView.builder(
      // physics: const NeverScrollableScrollPhysics(),
      //    shrinkWrap: true,
      itemCount: controller.exchangeList.length,
      padding: EdgeInsets.only(top: 26.w),

      itemBuilder: (context, index) {
        return Container(
          padding: EdgeInsets.only(left: 13.w, right: 13.w),
          margin: EdgeInsets.only(bottom: 24.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextView(
                text: controller.exchangeList[index].redemptionName ?? '',
                color: COLOR.color_333333,
                fontSize: 14.w,
                fontWeight: FontWeight.w500,
              ),
              Container(
                width: 74.w,
                height: 32.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: controller.exchangeList[index].status == 1
                      ? COLOR.color_c74e42
                      : COLOR.color_999999.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.all(Radius.circular(16.w)),
                ),
                child: TextView(
                  text:
                      "${controller.exchangeList[index].redemptionIntegral}积分",
                  color: controller.exchangeList[index].status == 1
                      ? COLOR.white
                      : COLOR.color_7a6b55,
                  fontSize: 13.w,
                ),
              ).onOpaqueTap(
                () {
                  controller.clickExchange(controller.exchangeList[index]);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  dealWithGiftList(List<CheckinGiftList> giftList) {
    String giftMsg = '';
    for (var i = 0; i < giftList.length; i++) {
      giftMsg = giftMsg +
          dealWithGiftMsg(giftList[i].giftId ?? '', giftList[i].giftNum ?? 0);
    }
    return giftMsg;
  }

  dealWithGiftMsg(String giftId, int count) {
    switch (giftId) {
      case 'userPoints':
        return "${count > 0 ? "$count" : "0"}积分 ";
      case 'aiNum': //ai 去衣
        return "ai去衣${count > 0 ? "*$count" : ""}次 ";
      case 'gold': //观影券
        return "金币${count > 0 ? "*$count" : ""} ";
      case 'canDownloadNum': //金币会员
        return "视频下载${count > 0 ? "*$count" : ""}次 ";
      default: //未签到
        return "10积分 ";
    }
  }

  ///1.积分 2.用户功能权限(各种使用次数) 3.金币 4.折扣券
  getGiftImg(int type) {
    switch (type) {
      case 1:
        return AppImagePath.discovery_signin_icon_score;
      case 2:
        return AppImagePath.discovery_signin_icon_ai;
      case 3:
        return AppImagePath.discovery_signin_icon_coin;
      case 4:
        return AppImagePath.discovery_signin_icon_discount;
    }
  }

  getSigninDesc(CheckinResList m) {
    String desc = "";
    if (m.checkInGifts != null) {
      desc += getSigninItemDesc(
          m.checkInGifts![0].giftId ?? '', m.checkInGifts![0].giftNum ?? 0);
    }
    return desc;
    for (var i = 0; i < m.checkInGifts!.length; i++) {
      desc += getSigninItemDesc(
          m.checkInGifts![i].giftId ?? '', m.checkInGifts![i].giftNum ?? 0);
      if (i < m.checkInGifts!.length - 1) {
        desc += " ";
      }
    }
    return desc;
  }

  getSigninItemDesc(String giftId, int count) {
    switch (giftId) {
      case 'userPoints': //未签到
        return "${count > 0 ? "$count" : "0"}积分";
      case 'aiNum': //ai 去衣
        return "ai去衣${count > 0 ? "*$count" : ""}";
      case 'gold': //观影券
        return "金币${count > 0 ? "*$count" : ""}";
      case 'canDownloadNum': //金币会员
        return "视频下载${count > 0 ? "*$count" : ""}";
      case 'coupon1': //金币会员
        return "折扣券${count > 0 ? "$count" : "0"}";
      default: //未签到
        return "10积分";
    }
  }
}
