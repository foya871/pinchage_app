import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/earn_by_sharing/earn_by_sharing_page_controller.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';
import 'package:pinchage_app/generate/app_image_path.dart';

import 'broker_certification_page_controller.dart';

class BrokerCertificationPage
    extends GetView<BrokerCertificationPageController> {
  List<String> list1 = [
    "1.经济人拥有专属的聊天通道，能直接与客人进行私信沟通\n2.资源会在雅间区域展示\n3.认证之后将获得流量支持，包括周期性置顶/广告展示/活动派单等，让你不用愁没有客户的焦虑",
    "1.个人是官方认证的单飞楼凤或兼职外围\n 2.通过认证后拥有认证专区的专属曝光通道，享受平台用户预约权益\n3.平台会给予更多流量扶持，专属置顶位置"
        "1.城市代理拥有专属的聊天通道，能直接与客人进行私信沟通\n2.资源会在91品尝-赔付专区展示\n3.发布资源只接受你当前所认证的城市代理资源，其它城市资源不予通过\n4.招募城市代理专员，线下考察收集好玩的水疗会所/站街资源/楼凤女郎等。用户解锁金币可获得50%分成，前期平台会进行流量扶持",
  ];
  List<String> list2 = [
    "如何申请成为经济人",
    "如何申请个人认证",
    "如何申请省份代理",
  ];
  List<String> list3 = [
    "*如果无法正常打开网站，请使用google浏览器打开*\n1.下载openIM app",
    "*如果无法正常打开网站，请使用google浏览器打开*\n 1.下载openIM app",
    "*如果无法正常打开网站，请使用google浏览器打开*\n1.下载openIM app"
  ];
  List<String> list4 = [
    "2.下载成功后，复制以下账号ID（需要互加好友才能正\n常聊天，工作人员看到你的添加请求后会加你好友，\n注意通过验证信息即可）openIM 账号ID：8358347309",
    "2.下载成功后，复制以下账号ID（需要互加好友才能正常聊天，工作人员看到你的添加请求后会加你好友，注意通过验证信息即可）openIM 账号ID：8358347309"
        "2.下载成功后，复制以下账号ID（需要互加好友才能正\n常聊天，工作人员看到你的添加请求后会加你好友，注\n意通过验证信息即可）\nopenIM 账号ID：8358347309"
  ];
  int type = 1;

  BrokerCertificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: Icon(
          Icons.arrow_back_ios,
          color: COLOR.black,
          size: 20.r,
        ).onTap(() => Get.back()),
      ),
      backgroundColor: Colors.white,
      body: _bodyView(),
    );
  }

  _bodyView() {
    return SingleChildScrollView(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _shareQRView(),

          // _shareBottomView(),
        ],
      ),
    );
  }

  _shareQRView() {
    return Screenshot(
      controller: controller.screenshotController,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            width: double.infinity,
            height: 1.sh,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.mine_mine_borker_certification),
                fit: BoxFit.fill,
              ),
            ),
            child: Column(
              children: [
                120.w.verticalSpace,
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.w),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(12)),
                    border: Border.all(color: Color(0xFF8f8f98)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        list1[type],
                        style: TextStyle(
                            color: Color(0xFF333333), fontSize: 14.sp),
                      ),
                      12.verticalSpace,
                    ],
                  ),
                ),
                12.verticalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      list2[type],
                      style: TextStyle(color: Colors.black, fontSize: 18.sp),
                    ),
                    12.verticalSpace,
                    Text(
                      list3[type],
                      style:
                          TextStyle(color: Color(0xFF333333), fontSize: 14.sp),
                    ),
                    12.verticalSpace,
                    ImageView(
                      src: AppImagePath.mine_mine_borker_dowload,
                      fit: BoxFit.fitWidth,
                      width: 200.w,
                    ),
                    24.verticalSpace,
                    Text(
                      list4[type],
                      style:
                          TextStyle(color: Color(0xFF333333), fontSize: 14.sp),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // _shareBottomView() {
  //   return Container(
  //     margin: EdgeInsets.symmetric(horizontal: 15.w),
  //     width: double.infinity,
  //     child: Column(
  //       mainAxisAlignment: MainAxisAlignment.start,
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Container(
  //           margin: EdgeInsets.only(left: 16.w),
  //           child: InkWell(
  //             onTap: () => controller.onClickWith(),
  //             child: TextView(
  //               '提现 >',
  //               textColor: COLOR.color_f1ebd5,
  //               textSize: 15.w,
  //               fontWeight: FontWeight.w600,
  //               textAlign: TextAlign.start,
  //             ),
  //           ),
  //         ),
  //         SizedBox(height: 10.w),
  //         Flex(
  //           direction: Axis.horizontal,
  //           children: [
  //             Expanded(
  //                 flex: 1,
  //                 child: InkWell(
  //                   onTap: () {
  //                     controller.onCaptureClick(
  //                         Get.context!, controller.screenshotController);
  //                   },
  //                   child: Container(
  //                     margin: EdgeInsets.only(left: 16.w),
  //                     alignment: Alignment.center,
  //                     height: 44.w,
  //                     decoration: const BoxDecoration(
  //                       color: COLOR.color_f1ebd5,
  //                       borderRadius: BorderRadius.only(
  //                           topLeft: Radius.circular(5),
  //                           bottomLeft: Radius.circular(5),
  //                           bottomRight: Radius.circular(5)),
  //                     ),
  //                     child: TextView(
  //                       '保存二维码',
  //                       textColor: COLOR.color_111316,
  //                       textSize: 15.w,
  //                       fontWeight: FontWeight.w600,
  //                       textAlign: TextAlign.start,
  //                     ),
  //                   ),
  //                 )),
  //             Expanded(
  //               flex: 1,
  //               child: InkWell(
  //                 onTap: () {
  //                   AppUtils.copyToClipboard(controller.shareUrl.value);
  //                 },
  //                 child: Container(
  //                   margin: EdgeInsets.only(left: 20.w, right: 16.w),
  //                   alignment: Alignment.center,
  //                   height: 44.w,
  //                   decoration: const BoxDecoration(
  //                     color: COLOR.color_f1ebd5,
  //                     borderRadius: BorderRadius.only(
  //                         topLeft: Radius.circular(5),
  //                         bottomLeft: Radius.circular(5),
  //                         bottomRight: Radius.circular(5)),
  //                   ),
  //                   child: TextView(
  //                     '复制分享链接',
  //                     textColor: COLOR.color_111316,
  //                     textSize: 15.w,
  //                     fontWeight: FontWeight.w600,
  //                     textAlign: TextAlign.start,
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //         SizedBox(height: 15.w),
  //         Container(
  //           width: double.infinity,
  //           height: 140.w,
  //           decoration: BoxDecoration(
  //             color: COLOR.color_1a1d29,
  //             borderRadius: BorderRadius.circular(15.w),
  //           ),
  //           child: Obx(
  //             () => Column(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Flex(
  //                   direction: Axis.horizontal,
  //                   children: [
  //                     Expanded(
  //                         child: _incomeItemView('当月收益',
  //                             '${controller.userProxyData.value.brokerageMonth}')),
  //                     Expanded(
  //                         child: _incomeItemView('累积收益',
  //                             '${controller.userProxyData.value.promoteBalanceTotal}')),
  //                   ],
  //                 ),
  //                 SizedBox(height: 15.w),
  //                 Flex(
  //                   direction: Axis.horizontal,
  //                   children: [
  //                     Expanded(
  //                         child: _incomeItemView('当月推广人数',
  //                             '${controller.userProxyData.value.inviteUserMonthNum}')),
  //                     Expanded(
  //                         child: _incomeItemView('累积推广人数',
  //                             '${controller.userProxyData.value.inviteUserNum}')),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //         SizedBox(height: 15.w),
  //         TextView(
  //           '活动规则',
  //           textSize: 15.w,
  //           textColor: Colors.white,
  //           fontWeight: FontWeight.w600,
  //           textAlign: TextAlign.start,
  //         ),
  //         SizedBox(height: 3.w),
  //         TextView('1.在APP中，我的-分享推广中，分享推广码或推广链接给好友',
  //             textSize: 14.w,
  //             textColor: Colors.white,
  //             fontWeight: FontWeight.w500,
  //             textAlign: TextAlign.start),
  //         SizedBox(height: 3.w),
  //         TextView('2.用户下载安装APP后，自动绑定推荐关系，用户开通会员，最高可返55%',
  //             textSize: 14.w,
  //             textColor: Colors.white,
  //             fontWeight: FontWeight.w500,
  //             textAlign: TextAlign.start),
  //       ],
  //     ),
  //   );
  // }

  _incomeItemView(String title, String content) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 5.w),
        Text(
          content,
          style: TextStyle(
            color: Colors.white,
            fontSize: 14.w,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
