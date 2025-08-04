import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/model/discovery/points_detail_model.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../utils/color.dart';
import '../../../../utils/utils.dart';
import '../../../model/discovery/integral_detail_list_model.dart';
import 'points_detail_controller.dart';

class PointsDetailPage extends StatelessWidget {
  PointsDetailPage({super.key});

  final PointsDetailController controller = Get.put(PointsDetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:  AppBarView(
          titleText: '积分明细',
        ),
        body: RefreshIndicator(
            child: PagedListView<int, IntegralDetailListModel>(
              padding: EdgeInsets.only(top: 12.w),
              pagingController: controller.pagingController,
              addAutomaticKeepAlives: true,
              builderDelegate: PagedChildBuilderDelegate(
                itemBuilder: (context, item, index) {
                  return _buildItem(item);
                },
                noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                noItemsFoundIndicatorBuilder: (context) => const NoData(),
              ),
            ),
            onRefresh: () async {
              controller.pagingController.refresh();
            }));
  }

  _buildItem(IntegralDetailListModel model) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 14.w,vertical: 4.w),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      height: 60.w,
      decoration: BoxDecoration(
        color: COLOR.color_999999.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.only(right: 6.w),
            width: 104.w,
            child: TextView(
                text: model.productName ?? '',
                fontSize: 14.w,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                color: COLOR.color_333333),
          ),
          SizedBox(
            width: 150.w,
            child: TextView(
                text: model.desc ?? "",
                fontSize: 14.w,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                color: COLOR.color_666666),
          ),
          const Spacer(),
          TextView(
              text: "积分 ",
              fontSize: 14.w,
              fontWeight: FontWeight.w400,
              color: COLOR.color_666666),
          TextView(
              text: "${model.mark == 1 ? "+":"-"}${model.amount}",
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
              color: COLOR.color_CF5140),
        ],
      ),
    );
  }
}
