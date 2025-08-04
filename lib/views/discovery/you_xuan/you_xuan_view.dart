import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../components/ad_banner/ad_banner.dart';
import '../../../components/compensation_cell/compensation_item_cell.dart';
import '../../../components/image_view.dart';
import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../generate/app_image_path.dart';
import '../../../model/community/meet_user_model.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import 'you_xuan_controller.dart';

class YouXuanPage extends StatelessWidget {
  YouXuanPage({super.key});

  final YouXuanController controller = Get.put(YouXuanController());

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
        headerSliverBuilder: (context, innerBoxScrolled) {
          return [
            SliverToBoxAdapter(
                child: const AdBanner(adress: AdPlaceNameEnum.BT_BANNER)
                    .marginOnly(top: 11.w, left: 16.w, right: 16.w)),
            SliverToBoxAdapter(
              child: Container(
                height: 80.w,
                margin: EdgeInsets.only(
                    top: 16.w, bottom: 20.w, right: 16.w, left: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ImageView(
                            src: AppImagePath.discovery_function_1,
                            width: 80.w,
                            height: 80.w,
                            fit: BoxFit.cover)
                        .onOpaqueTap(() => controller.onClick('一元夺魁')),
                    ImageView(
                            src: AppImagePath.discovery_function_2,
                            width: 80.w,
                            height: 80.w,
                            fit: BoxFit.cover)
                        .onOpaqueTap(() => controller.onClick('私人定制')),
                    ImageView(
                            src: AppImagePath.discovery_function_3,
                            width: 80.w,
                            height: 80.w,
                            fit: BoxFit.cover)
                        .onOpaqueTap(() => controller.onClick('视频认证')),
                    ImageView(
                            src: AppImagePath.discovery_function_4,
                            width: 80.w,
                            height: 80.w,
                            fit: BoxFit.cover)
                        .onOpaqueTap(() => controller.onClick('入驻商家')),
                  ],
                ),
              ),
            ),
          ];
        },
        body: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w),
              padding: EdgeInsets.only(left: 10.w, right: 10.w),
              color: COLOR.color_F6F2EF,
              height: 48.w,
              child: TabBar(
                controller: controller.menuController,
                isScrollable: true,
                labelPadding: EdgeInsets.only(right: 24.w),
                tabAlignment: TabAlignment.start,
                onTap: (index) {
                  controller.menuIndex.value = index;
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
        ));
  }
}
