import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/community/detail/community_detail_page_controller.dart';
import 'package:pinchage_app/views/community/list/community_picture_cell.dart';

import '../../../components/base_page/base_loading_widget.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';
import '../../player/views/comment_list.dart';
import '../list/community_bottom_cell.dart';
import '../list/community_content_cell.dart';
import '../list/community_top_cell.dart';

class CommunityDetailPage extends StatelessWidget {
  CommunityDetailPage({super.key});

  final logic = Get.find<CommunityDetailPageController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: logic,
        builder: (logic) {
          return Scaffold(
            appBar: AppBarView(
              titleText: "帖子详情",
              bottom: PreferredSize(
                preferredSize: Size.fromHeight(1.w),
                child: Container(
                  height: 1.w,
                  color: COLOR.hexColor("#26000000"),
                ),
              ),
            ),
            body: logic.community.dynamicId != 0
                ? EasyRefresh(
                    onRefresh: () {
                      logic.getDynamicInfo();
                      logic.playCommentListKey.currentState
                          ?.onRefreshComments();
                    },
                    onLoad: () {
                      logic.playCommentListKey.currentState?.onLoadComments();
                    },
                    child: NestedScrollView(
                      floatHeaderSlivers: true,
                      physics: const AlwaysScrollableScrollPhysics(),
                      controller: ScrollController(),
                      headerSliverBuilder: (context, bodyIsScrolled) {
                        return <Widget>[
                          CommunityTopCell(
                            model: logic.community,
                            isNeedNotify: true,
                          )
                              .marginOnly(
                                left: 16.w,
                                top: 20.w,
                                right: 16.w,
                              )
                              .sliver,

                          CommunityContentCell(
                            data: logic.community,
                            showContent: true,
                          )
                              .marginOnly(left: 16.w, top: 10.w, right: 16.w)
                              .sliver,
                          CommunityPictureCell(
                            model: logic.community,
                            canBrowsePic: true,
                            callback: () {
                              if (logic.community.reasonType == 1) {
                                logic.toVip(context);
                              } else {
                                logic
                                    .buyDynamic(logic.community.dynamicId ?? 0);
                              }
                            },
                          ).sliver,
                          // _buildCoverView(context),
                          // _buildTagsView(),
                          SliverToBoxAdapter(
                            child: CommunityBottomCell(
                              model: logic.community,
                              isShowTopic: false,
                            ).marginSymmetric(horizontal: 16.w, vertical: 10.w),
                          ),
                          // SliverToBoxAdapter(
                          //   child: InsertAd(
                          //     adress: AdPlaceNameEnum.COMMUNITY_COMICS,
                          //   ).marginOnly(left: 14.w, top: 14.w, right: 14.w),
                          // ),
                          Divider(color: COLOR.hexColor('F0F0F0'), height: 1.w)
                              .marginVertical(10.w)
                              .sliver,
                          TextView(
                            text:
                                "全部评论(${Utils.numFmt(logic.community.commentNum ?? 0)})",
                            style: TextStyle(
                                color: COLOR.color_333333,
                                fontSize: 17.w,
                                fontWeight: FontWeight.bold),
                          )
                              .marginSymmetric(horizontal: 16.w, vertical: 10.w)
                              .sliver
                        ];
                      },
                      body: PlayCommentList(
                        key: logic.playCommentListKey,
                        type: CommentTypeEnumValue.circle,
                        dynamicId: logic.community.dynamicId,
                      ),
                    ),
                  )
                : const BaseLoadingWidget(),
          );
        });
  }
}
