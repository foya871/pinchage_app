import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/utils.dart';

import 'controller.dart';
import 'widgets/auth_score.dart';
import 'widgets/contact_info.dart';
import 'widgets/evaluate.dart';
import 'widgets/footer.dart';
import 'widgets/jump_2_share_page_btn.dart';
import 'widgets/meet_base_info.dart';
import 'widgets/new_user_tip.dart';
import 'widgets/nick_name.dart';
import 'widgets/order_indemnity_infos.dart';
import 'widgets/page_view_header.dart';
import 'widgets/release_user_info.dart';
import 'widgets/some_numbers.dart';
import 'widgets/tabbar.dart';
import 'widgets/warn_marquee.dart';

class CustomFloatingActionButtonLocation extends FloatingActionButtonLocation {
  final double yOffset;
  final double xOffset;

  const CustomFloatingActionButtonLocation({
    this.yOffset = 0,
    this.xOffset = 0,
  });

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    final double x = scaffoldGeometry.scaffoldSize.width -
        scaffoldGeometry.minInsets.right -
        56.0 +
        xOffset;
    final double y = scaffoldGeometry.scaffoldSize.height -
        scaffoldGeometry.minInsets.bottom -
        56.0 +
        yOffset;
    return Offset(x, y);
  }
}

class MeetGirlUserDetailPage extends GetView<MeetGirlUserDetailController> {
  MeetGirlUserDetailPage({super.key, required this.meetUserId})
      : controllerTag = Utils.generateUniqueString(meetUserId.toString());

  final int meetUserId;

  final String controllerTag;

  @override
  String? get tag => controllerTag;

  Widget _buildCommentPadding(Widget child) => Padding(
        padding: controller.horizontalPadding,
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Obx(() => Text(controller.meetUserDetail.value.nickName ?? '')),
        actions: const [Jump2SharePageBtnWidget()],
      ),
      floatingActionButtonLocation: const CustomFloatingActionButtonLocation(
        yOffset: -80,
        xOffset: -20,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.transparent,
        onPressed: () {
          Get.toNamed(Routes.guideToPreventingFraud);
        },
        child: Image.asset(AppImagePath.mine_ic_guide),
      ),
      body: DefaultTabController(
        length: controller.tabNames.length,
        child: Stack(
          children: [
            NestedScrollView(
              floatHeaderSlivers: true,
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: Column(
                      spacing: 10.w,
                      children: [
                        /// 温馨提示
                        const WarnMarqueeWidget(),

                        /// 页面头部
                        PageViewHeader(meetUserId: meetUserId),

                        /// 昵称
                        _buildCommentPadding(Obx(() => NickNameWidget(
                              nickName:
                                  controller.meetUserDetail.value.nickName ??
                                      '',
                            ))),

                        /// 成交和赔偿
                        _buildCommentPadding(OrderIndemnityInfosWidget(
                          meetUserId: meetUserId,
                        )),

                        // SizedBox(
                        //   height: 10.w,
                        // ),

                        /// 发布数, 收藏数, 更新时间
                        _buildCommentPadding(SomeNumbersWidget(
                          meetUserId: meetUserId,
                        )),

                        _buildCommentPadding(AuthScoreWidget(
                          meetUserId: meetUserId,
                        )),

                        /// 新手提醒
                        Container(
                          color: const Color(0xffdbdbdb),
                          padding: EdgeInsets.symmetric(vertical: 13.w),
                          child: _buildCommentPadding(const NewUserTipWidget()),
                        ),

                        // SizedBox(
                        //   height: 10.w,
                        // ),

                        /// 发布者信息
                        _buildCommentPadding(ReleaseUserInfoWidget(
                          meetUserId: meetUserId,
                        )),

                        // SizedBox(
                        //   height: 10.w,
                        // ),

                        /// 联系方式
                        _buildCommentPadding(ContactInfoWidget(
                          meetUserId: meetUserId,
                        )),

                        /// TabBar
                        SizedBox(
                          width: double.infinity,
                          child: TabBarWidget(meetUserId: meetUserId),
                        ),
                      ],
                    ),
                  ),
                ];
              },
              body: TabBarView(children: [
                _buildCommentPadding(
                  MeetBaseInfoWidget(meetUserId: meetUserId),
                ),
                _buildCommentPadding(EvaluateWidget(meetUserId: meetUserId)),
              ]),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Divider(
                      height: 1,
                      color: Color(0xfff3eeea),
                    ),
                    SafeArea(
                      child: SizedBox(
                        height: 56.w,
                        child: FooterWidget(meetUserId: meetUserId),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
