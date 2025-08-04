import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/compensation_cell/compensation_item_cell.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../components/no_more/no_more.dart';
import '../../../../model/community/meet_user_model.dart';
import '../../../../utils/color.dart';
import 'compensation_controller.dart';

class CompensationPage extends StatelessWidget {
  CompensationPage({super.key});

  final CompensationController controller = Get.put(CompensationController());

  @override
  Widget build(BuildContext context) {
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
                () => controller.mainList.length > 1
                    ? Container(
                        padding: EdgeInsets.only(left: 10.w, top: 5.w),
                        height: 37.w,
                        alignment: Alignment.centerLeft,
                        child: TabBar(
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
                        ))
                    : Container(
                        height: 37.w,
                        alignment: Alignment.centerLeft,
                        child: Text('全部',
                                style: TextStyle(
                                    fontSize: 12.w, color: COLOR.color_C74E42))
                            .marginLeft(10.w),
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
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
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
        ),
      ],
    );
  }
}
