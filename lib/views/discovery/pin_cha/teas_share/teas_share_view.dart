import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_more.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../model/community/meet_user_model.dart';
import '../tea_friends_cell.dart';
import 'teas_share_controller.dart';

class TeasSharePage extends StatelessWidget {
  const TeasSharePage({super.key, required this.tag});
  final String tag;

  @override
  Widget build(BuildContext context) {
    final TeasShareController controller =
        Get.put(TeasShareController(tag: tag), tag: tag);
    return Column(
      children: [
        Container(
          margin:
              EdgeInsets.only(top: 5.w, bottom: 10.w, left: 16.w, right: 16.w),
          color: COLOR.color_F6F2EF,
          height: 74.w,
          child: Column(
            children: [
              Obx(
                () => Container(
                  padding: EdgeInsets.only(left: 10.w, top: 5.w),
                  height: 37.w,
                  alignment: Alignment.centerLeft,
                  child: controller.mainList.length > 1
                      ? TabBar(
                          isScrollable: true,
                          labelPadding: EdgeInsets.only(right: 24.w),
                          tabAlignment: TabAlignment.start,
                          controller: controller.tabControllerType,
                          indicator: const BoxDecoration(
                            color: COLOR.transparent,
                          ),
                          dividerColor: COLOR.transparent,
                          labelStyle: TextStyle(
                            fontSize: 12.w,
                            color: COLOR.color_C74E42,
                          ),
                          unselectedLabelStyle: TextStyle(
                            fontSize: 12.w,
                            color: COLOR.color_666666,
                          ),
                          tabs: controller.mainList
                              .map((e) => Tab(text: e))
                              .toList(),
                          onTap: (index) {
                            controller.onTypeTap(controller.mainList[index]);
                          },
                        )
                      : Container(
                          alignment: Alignment.centerLeft,
                          child: Text('全部',
                              style: TextStyle(
                                  fontSize: 12.w, color: COLOR.color_C74E42)),
                        ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(left: 10.w, bottom: 5.w),
                height: 37.w,
                alignment: Alignment.centerLeft,
                child: TabBar(
                  isScrollable: true,
                  labelPadding: EdgeInsets.only(right: 24.w),
                  tabAlignment: TabAlignment.start,
                  controller: controller.tabControllerSubType,
                  indicator: const BoxDecoration(
                    color: COLOR.transparent,
                  ),
                  dividerColor: COLOR.transparent,
                  labelStyle: TextStyle(
                    fontSize: 12.w,
                    color: COLOR.color_C74E42,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 12.w,
                    color: COLOR.color_666666,
                  ),
                  tabs: controller.subList.map((e) => Tab(text: e)).toList(),
                  onTap: (index) {
                    controller.onSubTypeTap(controller.subList[index]);
                  },
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
              child: PagedListView<int, MeetUserModel>.separated(
                padding: EdgeInsets.only(top: 7.w),
                addAutomaticKeepAlives: true,
                pagingController: controller.pagingController,
                builderDelegate: PagedChildBuilderDelegate<MeetUserModel>(
                  noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, item, index) {
                    return TeaFriendsCell(
                      model: item,
                      type: tag == 'share'
                          ? TeaCellType.share
                          : tag == 'person'
                              ? TeaCellType.person
                              : TeaCellType.store,
                    );
                  },
                ),
                separatorBuilder: (BuildContext context, int index) => SizedBox(
                  height: 10.w,
                ),
              ),
              onRefresh: () async {
                controller.pagingController.refresh();
              }),
        ),
      ],
    );
  }
}
