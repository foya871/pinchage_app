import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/community/community_page_controller.dart';
import 'package:pinchage_app/views/community/recommend/community_recommend_page.dart';

import '../../components/diolog/dialog.dart';
import '../../components/image_view.dart';
import '../../components/tab_bar/taste_tea_tab_bar.dart';
import '../../services/user_service.dart';
import '../../utils/color.dart';
import 'follows/community_follow_page.dart';

class CommunityPage extends GetView<CommunityPageController> {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            toolbarHeight: 48,
            leadingWidth: 0,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Divider(
                color: COLOR.color_F0F0F0,
                thickness: 1.w,
              ),
            ),
            bottomOpacity: 1,
            leading: const SizedBox.shrink(),
            title: TasteTeaTabBar(
                tabStrings: controller.tabs,
                imagePath: AppImagePath.tabbar_common_indicator,
                labelColor: COLOR.color_333333,
                unselectedLabelColor: COLOR.color_666666,
                controller: controller.tabController)),
        floatingActionButton: ImageView(
          src: AppImagePath.community_icon_release,
          height: 50.w,
          fit: BoxFit.contain,
        ).onOpaqueTap(() => showBottomDialog(context)),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        body: TabBarView(
          controller: controller.tabController,
          children: controller.tabs.mapIndexed((index, e) {
            if (e == '关注') {
              return CommunityFollowPage(pageIndex: index,);
            } else {
              return CommunityRecommendPage(
                classifyName: e,
                pageIndex: index,
              );
            }
          }).toList(),
        ));
  }

  showBottomDialog(BuildContext context) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            width: double.infinity,
            height: 250.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.w),
                topRight: Radius.circular(16.w),
              ),
            ),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(14.w),
                      child: SizedBox(width: 14.w),
                    ),
                    Expanded(
                      child: Container(
                        alignment: Alignment.center, // 使文字居中
                        child: Text(
                          '发布帖子',
                          style: TextStyle(
                            color: COLOR.hexColor('#FF333333'),
                            fontSize: 16.w,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(14.w),
                      child: Image.asset(
                        AppImagePath.community_icon_dialog_close,
                        width: 30.w,
                        height: 30.w,
                      ),
                    ).onOpaqueTap(() {
                      Navigator.pop(context);
                    }),
                  ],
                ).marginSymmetric(vertical: 13.w),
                // Divider(color: COLOR.hexColor('#F0F0F0'), height: 1.w),
                SizedBox(height: 15.w),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 47.w),
                  child: Row(
                    children: <Widget>[
                      Container(
                        width: 136.w,
                        height: 100.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: COLOR.color_999999.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(15.w)),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Image.asset(
                              AppImagePath.community_icon_release_video,
                              width: 50.w,
                              height: 50.w,
                            ),
                            SizedBox(height: 9.w),
                            Text(
                              '视频',
                              style: TextStyle(
                                color: COLOR.color_333333,
                                fontSize: 14.w,
                                fontWeight: FontWeight.w500,
                              ),
                            )
                          ],
                        ).onOpaqueTap(() {
                          if (Get.find<UserService>().isVIP == false) {
                            showAlertDialog(
                              Get.context!,
                              title: "提示",
                              message: '购买高级会员才可以发帖子哦！',
                              leftText: '取消',
                              rightText: "充值会员",
                              onRightButton: () => Get.toVip(),
                            );
                            return;
                          }
                          Navigator.pop(context);
                          Get.toReleaseCommunity(pageType: 1);
                        }),
                      ),
                      const Spacer(),
                      Container(
                          width: 136.w,
                          height: 100.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: COLOR.color_999999.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(15.w)),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Image.asset(
                                AppImagePath.community_icon_release_image,
                                width: 50.w,
                                height: 50.w,
                              ),
                              SizedBox(height: 9.w),
                              Text(
                                '图文',
                                style: TextStyle(
                                  color: COLOR.color_333333,
                                  fontSize: 14.w,
                                  fontWeight: FontWeight.w500,
                                ),
                              )
                            ],
                          ).onOpaqueTap(() {
                            if (Get.find<UserService>().isVIP == false) {
                              showAlertDialog(
                                Get.context!,
                                title: "提示",
                                message: '购买高级会员才可以发帖子哦！',
                                leftText: '取消',
                                rightText: "充值会员",
                                backgroundImage:
                                    AppImagePath.app_default_dialog_bg,
                                onRightButton: () => Get.toVip(),
                              );
                              return;
                            }
                            Navigator.pop(context);
                            Get.toReleaseCommunity(pageType: 2);
                          })),
                    ],
                  ),
                ),
              ],
            ),
          );
        });
  }
}
