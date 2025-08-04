import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_more.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../components/text_view.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/discovery/broker_model.dart';
import 'merchant_controller.dart';

class MerchantView extends StatefulWidget {
  const MerchantView({super.key});

  @override
  State<MerchantView> createState() => _MerchantViewState();
}

class _MerchantViewState extends State<MerchantView> {
  final controller = Get.put(MerchantController());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(
        isShowBottomLine: true,
        titleText: "入驻商家",
      ),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxScrolled) {
        return [
          // if (controller.topBrokerList.isNotEmpty)
          Obx(() {
            return controller.topBrokerList.isNotEmpty
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(
                            top: 8.w, left: 16.w, right: 16.w, bottom: 10.w),
                        child: TextView(
                          text: "本月王牌经纪人",
                          fontSize: 18.w,
                          color: COLOR.color_333333,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Stack(
                            children: [
                              Container(
                                width: 120.w,
                                height: 160.w,
                                decoration: BoxDecoration(
                                  color: COLOR.white,
                                  border: Border.all(
                                    color: COLOR.hexColor("f3eeea"),
                                  ),
                                  borderRadius: BorderRadius.circular(8.w),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ImageView(
                                      src: controller.topBrokerList[0].logo ??
                                          "",
                                      width: 68.w,
                                      height: 68.w,
                                      borderRadius: BorderRadius.circular(68.w),
                                    ),
                                    TextView(
                                      text:
                                          "${controller.topBrokerList[0].nickName}",
                                      fontSize: 14.w,
                                      color: COLOR.hexColor("202020"),
                                      fontWeight: FontWeight.w500,
                                    ).marginOnly(top: 7.w, bottom: 7.w),
                                    Container(
                                      height: 16.w,
                                      width: 96.w,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: COLOR
                                            .hexColor("f75444")
                                            .withValues(alpha: 0.7),
                                        borderRadius:
                                            BorderRadius.circular(4.w),
                                      ),
                                      child: TextView(
                                          text:
                                              "妹子数量：${controller.topBrokerList[0].meetUsers?.length ?? 0}",
                                          fontSize: 11.w,
                                          color: COLOR.white),
                                    ),
                                    Container(
                                      height: 16.w,
                                      width: 96.w,
                                      margin: EdgeInsets.only(top: 7.w),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: COLOR
                                            .hexColor("f75444")
                                            .withValues(alpha: 0.7),
                                        borderRadius:
                                            BorderRadius.circular(4.w),
                                      ),
                                      child: TextView(
                                          text:
                                              "保证金：${controller.topBrokerList[0].cashPledge ?? 0}",
                                          fontSize: 11.w,
                                          color: COLOR.white),
                                    )
                                  ],
                                ),
                              ),
                              Positioned(
                                left: 6.w,
                                child: ImageView(
                                  src: AppImagePath.discovery_top1,
                                  width: 16.w,
                                  height: 32.w,
                                ),
                              )
                            ],
                          ),
                          if (controller.topBrokerList.length > 1)
                            Stack(
                              children: [
                                Container(
                                  width: 120.w,
                                  height: 160.w,
                                  decoration: BoxDecoration(
                                    color: COLOR.white,
                                    border: Border.all(
                                      color: COLOR.hexColor("f3eeea"),
                                    ),
                                    borderRadius: BorderRadius.circular(8.w),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ImageView(
                                        src: controller.topBrokerList[1].logo ??
                                            "",
                                        width: 68.w,
                                        height: 68.w,
                                        borderRadius:
                                            BorderRadius.circular(68.w),
                                      ),
                                      TextView(
                                        text:
                                            "${controller.topBrokerList[1].nickName}",
                                        fontSize: 14.w,
                                        color: COLOR.hexColor("202020"),
                                        fontWeight: FontWeight.w500,
                                      ).marginOnly(top: 7.w, bottom: 7.w),
                                      Container(
                                        height: 16.w,
                                        width: 96.w,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: COLOR
                                              .hexColor("f75444")
                                              .withValues(alpha: 0.7),
                                          borderRadius:
                                              BorderRadius.circular(4.w),
                                        ),
                                        child: TextView(
                                            text:
                                                "妹子数量：${controller.topBrokerList[1].meetUsers?.length ?? 0}",
                                            fontSize: 11.w,
                                            color: COLOR.white),
                                      ),
                                      Container(
                                        height: 16.w,
                                        width: 96.w,
                                        margin: EdgeInsets.only(top: 7.w),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: COLOR
                                              .hexColor("f75444")
                                              .withValues(alpha: 0.7),
                                          borderRadius:
                                              BorderRadius.circular(4.w),
                                        ),
                                        child: TextView(
                                            text:
                                                "保证金：${controller.topBrokerList[1].cashPledge ?? 0}",
                                            fontSize: 11.w,
                                            color: COLOR.white),
                                      )
                                    ],
                                  ),
                                ),
                                Positioned(
                                  left: 6.w,
                                  child: ImageView(
                                    src: AppImagePath.discovery_top2,
                                    width: 16.w,
                                    height: 32.w,
                                  ),
                                )
                              ],
                            ),
                          if (controller.topBrokerList.length > 2)
                            Stack(
                              children: [
                                Container(
                                  width: 120.w,
                                  height: 160.w,
                                  decoration: BoxDecoration(
                                    color: COLOR.white,
                                    border: Border.all(
                                      color: COLOR.hexColor("f3eeea"),
                                    ),
                                    borderRadius: BorderRadius.circular(8.w),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ImageView(
                                        src: controller.topBrokerList[2].logo ??
                                            "",
                                        width: 68.w,
                                        height: 68.w,
                                        borderRadius:
                                            BorderRadius.circular(68.w),
                                      ),
                                      TextView(
                                        text:
                                            "${controller.topBrokerList[2].nickName}",
                                        fontSize: 14.w,
                                        color: COLOR.hexColor("202020"),
                                        fontWeight: FontWeight.w500,
                                      ).marginOnly(top: 7.w, bottom: 7.w),
                                      Container(
                                        height: 16.w,
                                        width: 96.w,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: COLOR
                                              .hexColor("f75444")
                                              .withValues(alpha: 0.7),
                                          borderRadius:
                                              BorderRadius.circular(4.w),
                                        ),
                                        child: TextView(
                                            text:
                                                "妹子数量：${controller.topBrokerList[2].meetUsers?.length ?? 0}",
                                            fontSize: 11.w,
                                            color: COLOR.white),
                                      ),
                                      Container(
                                        height: 16.w,
                                        width: 96.w,
                                        margin: EdgeInsets.only(top: 7.w),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          color: COLOR
                                              .hexColor("f75444")
                                              .withValues(alpha: 0.7),
                                          borderRadius:
                                              BorderRadius.circular(4.w),
                                        ),
                                        child: TextView(
                                            text:
                                                "保证金：${controller.topBrokerList[2].cashPledge ?? 0}",
                                            fontSize: 11.w,
                                            color: COLOR.white),
                                      )
                                    ],
                                  ),
                                ),
                                Positioned(
                                  left: 6.w,
                                  child: ImageView(
                                    src: AppImagePath.discovery_top3,
                                    width: 16.w,
                                    height: 32.w,
                                  ),
                                )
                              ],
                            )
                        ],
                      ).marginOnly(left: 16.w, right: 16.w),
                    ],
                  )
                : const SizedBox();
          }).sliverBox
        ];
      },
      body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              bottom: 10.w,
              top: 10.w,
            ),
            height: 48.w,
            child: Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextView(
                    text: "全部经纪人",
                    fontSize: 18.w,
                    color: COLOR.color_333333,
                    fontWeight: FontWeight.w600,
                  ),
                  Container(
                      width: 212.w,
                      height: 28.w,
                      padding: EdgeInsets.only(top: 1.w, bottom: 1.w),
                      decoration: BoxDecoration(
                        color: COLOR.white,
                        borderRadius: BorderRadius.circular(5.w),
                        border: Border.all(
                          color: COLOR.hexColor("f3eeea"),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 70.w,
                            height: 26.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.w),
                              color: controller.menuIndex.value == 0
                                  ? COLOR
                                      .hexColor("c74e42")
                                      .withValues(alpha: 0.2)
                                  : COLOR.white,
                            ),
                            child: TextView(
                              text: "成交最多",
                              fontSize: 12.w,
                              fontWeight: controller.menuIndex.value == 0
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: controller.menuIndex.value == 0
                                  ? COLOR.hexColor("c74e42")
                                  : COLOR.color_666666,
                            ),
                          ).onOpaqueTap(() {
                            controller.changeMenuIndex(0);
                          }),
                          Container(
                            width: 70.w,
                            height: 26.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.w),
                              color: controller.menuIndex.value == 1
                                  ? COLOR
                                      .hexColor("c74e42")
                                      .withValues(alpha: 0.2)
                                  : COLOR.white,
                            ),
                            child: TextView(
                              text: "妹子最多",
                              fontSize: 12.w,
                              fontWeight: controller.menuIndex.value == 1
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: controller.menuIndex.value == 1
                                  ? COLOR.hexColor("c74e42")
                                  : COLOR.color_666666,
                            ),
                          ).onOpaqueTap(() {
                            controller.changeMenuIndex(1);
                          }),
                          Container(
                            width: 70.w,
                            height: 26.w,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.w),
                              color: controller.menuIndex.value == 2
                                  ? COLOR
                                      .hexColor("c74e42")
                                      .withValues(alpha: 0.2)
                                  : COLOR.white,
                            ),
                            child: TextView(
                              text: "最新入驻",
                              fontSize: 12.w,
                              fontWeight: controller.menuIndex.value == 2
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: controller.menuIndex.value == 2
                                  ? COLOR.hexColor("c74e42")
                                  : COLOR.color_666666,
                            ),
                          ).onOpaqueTap(() {
                            controller.changeMenuIndex(2);
                          }),
                        ],
                      ))
                ],
              );
            }),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.w),
              child: RefreshIndicator(
                onRefresh: () async {
                  controller.pagingController.refresh();
                },
                child: PagedListView<int, BrokerModel>(
                  pagingController: controller.pagingController,
                  builderDelegate: PagedChildBuilderDelegate(
                    itemBuilder: (context, item, index) => MerchantItem(
                      broker: item,
                    ),
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

class MerchantItem extends StatelessWidget {
  const MerchantItem({super.key, required this.broker});

  final BrokerModel broker;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 368.w,
      margin: EdgeInsets.only(bottom: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  ImageView(
                    src: broker.logo ?? "",
                    width: 40.w,
                    height: 40.w,
                    borderRadius: BorderRadius.circular(40.w),
                  ).marginOnly(right: 6.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          TextView(
                            text: broker.nickName ?? "",
                            fontSize: 14.w,
                            color: COLOR.hexColor("333333"),
                            fontWeight: FontWeight.w500,
                          ),
                          ImageView(
                            src: AppImagePath.discovery_shangjia,
                            width: 43.w,
                            height: 16.w,
                          )
                        ],
                      ).marginOnly(bottom: 4.w),
                      TextView(
                        text: " ${broker.fakeOrderNum ?? 0}人约过",
                        fontSize: 11.w,
                        color: COLOR.hexColor("666666"),
                      ),
                    ],
                  )
                ],
              ),
              Row(
                children: [
                  TextView(
                    text: "查看更多",
                    fontSize: 12.w,
                    color: COLOR.color_999999,
                    fontWeight: FontWeight.w400,
                  ),
                  ImageView(
                    src: AppImagePath.discovery_right,
                    width: 11.w,
                    height: 13.w,
                  ).marginOnly(left: 4.w)
                ],
              )
            ],
          ),
          SizedBox(
            height: 196.w,
            child: ListView.builder(
              padding: EdgeInsets.only(top: 10.w),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final item = broker.meetUsers?[index];
                return Container(
                  width: 120.w,
                  height: 196.w,
                  margin: EdgeInsets.only(right: 6.w),
                  decoration: BoxDecoration(
                    color: COLOR.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(6.w),
                      topRight: Radius.circular(6.w),
                      bottomLeft: Radius.circular(12.w),
                      bottomRight: Radius.circular(12.w),
                    ),
                    border: Border.all(
                      color: COLOR.hexColor("f3eeea"),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ImageView(
                        src: item?.logo ?? "",
                        width: 120.w,
                        height: 142.w,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(6.w),
                          topRight: Radius.circular(6.w),
                        ),
                      ).onTap(() => Get.toMeetGirlUserDetail(
                          meetUserId: item?.meetUserId ?? 0)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextView(
                            text: item?.nickName ?? "",
                            fontSize: 13.w,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: FontWeight.w500,
                            color: COLOR.hexColor("333333"),
                          ),
                          TextView(
                            text:
                                "${item?.age ?? 0}岁/${item?.heightNum ?? 0}cm/${item?.bust ?? ""}",
                            fontSize: 11.w,
                            color: COLOR.hexColor("999999"),
                          )
                        ],
                      ).paddingOnly(left: 6.w, right: 6.w, top: 4.w),
                    ],
                  ),
                );
              },
              itemCount: broker.meetUsers?.length ?? 0,
            ),
          ),
          Container(
            width: 368.w,
            height: 0.5,
            color: COLOR.hexColor("e6dfda"),
          ).marginOnly(top: 16.w),
        ],
      ),
    ).onOpaqueTap(() => Get.toBloggerDetail(userId: broker.userId ?? 0));
  }
}
