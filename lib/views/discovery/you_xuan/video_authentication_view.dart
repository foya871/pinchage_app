import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_more.dart';
import 'package:pinchage_app/components/text_view.dart';

import '../../../components/compensation_cell/compensation_item_cell.dart';
import '../../../components/image_view.dart';
import '../../../model/community/meet_user_model.dart';
import '../../../model/meet/meet_user_list_model.dart';
import '../../../utils/color.dart';
import 'video_authentication_controller.dart';

class VideoAuthenticationView extends StatefulWidget {
  const VideoAuthenticationView({super.key});
  @override
  State<VideoAuthenticationView> createState() =>
      _VideoAuthenticationViewState();
}

class _VideoAuthenticationViewState extends State<VideoAuthenticationView> {
  final controller = Get.put(VideoAuthenticationController());

  @override
  void initState() {
    super.initState();
    controller.pagingController.addPageRequestListener((pageKey) {
      controller.queryUserMeetList(pageKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        isShowBottomLine: true,
        titleText: "视频认证",
      ),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxScrolled) {
        return [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.only(
                    top: 8.w, left: 16.w, right: 16.w, bottom: 10.w),
                child: TextView(
                  text: "新茶推荐",
                  fontSize: 18.w,
                  color: COLOR.color_333333,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Obx(() {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ...controller.topUserList.map(
                      (e) => Stack(
                        children: [
                          Container(
                            width: 118.w,
                            height: 140.w,
                            child: ImageView(
                              src: e.logo ?? "",
                              width: 118.w,
                              height: 140.w,
                              borderRadius: BorderRadius.circular(10.w),
                            ),
                          ),
                          Positioned(
                            bottom: 6.w,
                            left: 4.w,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextView(
                                  text: "${e.nickName}",
                                  fontSize: 12.w,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  color: COLOR.white,
                                ),
                                Container(
                                  height: 16.w,
                                  padding:
                                      EdgeInsets.only(left: 4.w, right: 4.w),
                                  decoration: BoxDecoration(
                                    color: COLOR.hexColor("#dda152"),
                                    borderRadius: BorderRadius.circular(4.w),
                                  ),
                                  child: TextView(
                                    text: "${e.price}/次",
                                    fontSize: 10.w,
                                    color: COLOR.white,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Stack(
                    //   children: [
                    //     Container(
                    //       width: 118.w,
                    //       height: 140.w,
                    //       child: ImageView(
                    //         src: "",
                    //         width: 118.w,
                    //         height: 140.w,
                    //         borderRadius: BorderRadius.circular(10.w),
                    //       ),
                    //     ),
                    //     Positioned(
                    //       bottom: 6.w,
                    //       left: 4.w,
                    //       child: Column(
                    //         crossAxisAlignment: CrossAxisAlignment.start,
                    //         children: [
                    //           TextView(
                    //             text: "北京外国语在校大…",
                    //             fontSize: 12.w,
                    //             maxLines: 1,
                    //             overflow: TextOverflow.ellipsis,
                    //             color: COLOR.white,
                    //           ),
                    //           Container(
                    //             height: 16.w,
                    //             padding: EdgeInsets.only(left: 4.w, right: 4.w),
                    //             decoration: BoxDecoration(
                    //               color: COLOR.hexColor("#dda152"),
                    //               borderRadius: BorderRadius.circular(4.w),
                    //             ),
                    //             child: TextView(
                    //               text: "1200/次",
                    //               fontSize: 10.w,
                    //               color: COLOR.white,
                    //             ),
                    //           )
                    //         ],
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    // Stack(
                    //   children: [
                    //     Container(
                    //       width: 118.w,
                    //       height: 140.w,
                    //       child: ImageView(
                    //         src: "",
                    //         width: 118.w,
                    //         height: 140.w,
                    //         borderRadius: BorderRadius.circular(10.w),
                    //       ),
                    //     ),
                    //     Positioned(
                    //       bottom: 6.w,
                    //       left: 4.w,
                    //       child: Column(
                    //         crossAxisAlignment: CrossAxisAlignment.start,
                    //         children: [
                    //           TextView(
                    //             text: "北京外国语在校大…",
                    //             fontSize: 12.w,
                    //             maxLines: 1,
                    //             overflow: TextOverflow.ellipsis,
                    //             color: COLOR.white,
                    //           ),
                    //           Container(
                    //             height: 16.w,
                    //             padding: EdgeInsets.only(left: 4.w, right: 4.w),
                    //             decoration: BoxDecoration(
                    //               color: COLOR.hexColor("#dda152"),
                    //               borderRadius: BorderRadius.circular(4.w),
                    //             ),
                    //             child: TextView(
                    //               text: "1200/次",
                    //               fontSize: 10.w,
                    //               color: COLOR.white,
                    //             ),
                    //           )
                    //         ],
                    //       ),
                    //     ),
                    //   ],
                    // )
                  ],
                ).marginOnly(left: 16.w, right: 16.w);
              }),
            ],
          ).sliverBox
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
            color: COLOR.color_F6F2EF,
            height: 48.w,
            child: TabBar(
              controller: controller.tabController,
              isScrollable: true,
              labelPadding: EdgeInsets.only(left: 8.w, right: 8.w),
              tabAlignment: TabAlignment.start,
              onTap: (index) {
                controller.menuIndex.value = index;
                controller.pagingController.refresh();
              },
              indicator: const BoxDecoration(
                color: COLOR.transparent,
              ),
              labelStyle: TextStyle(
                fontSize: 12.w,
                color: COLOR.color_C74E42,
              ),
              unselectedLabelStyle: TextStyle(
                fontSize: 12.w,
                color: COLOR.color_666666,
              ),
              dividerColor: COLOR.transparent,
              tabs: controller.menuList.map((e) => Tab(text: e)).toList(),
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.w),
              child: RefreshIndicator(
                onRefresh: () async {
                  controller.pagingController.refresh();
                },
                child: PagedGridView<int, MeetUserModel>(
                  pagingController: controller.pagingController,
                  showNoMoreItemsIndicatorAsGridChild: false,
                  showNewPageProgressIndicatorAsGridChild: false,
                  showNewPageErrorIndicatorAsGridChild: false,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 18 / 28,
                    mainAxisSpacing: 8.w,
                    crossAxisSpacing: 8.w,
                  ),
                  builderDelegate: PagedChildBuilderDelegate(
                    itemBuilder: (context, item, index) =>
                        CompensationItemCell(model: item),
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
