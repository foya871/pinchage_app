import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_more.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/model/discovery/exchange_model.dart';
import 'package:pinchage_app/views/discovery/signin/exchange_record_page_controller.dart';

import '../../../model/discovery/points_detail_model.dart';
import '../../../utils/color.dart';
import '../../../utils/utils.dart';

class ExchangeRecordPage extends GetView<ExchangeRecordPageController> {
  const ExchangeRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBarView(
        isShowBottomLine: true,
        title: TextView(
          text: '兑换记录',
          color: COLOR.color_333333,
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: EasyRefresh(
          controller: controller.refreshController,
          onRefresh: () async {
            controller.pagingController.refresh();
          },
          child: PagedListView.separated(
            pagingController: controller.pagingController,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            builderDelegate: PagedChildBuilderDelegate<PointsDetailModel>(
              firstPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              newPageProgressIndicatorBuilder: (context) =>
                  const SizedBox.shrink(),
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return _buildItemView(item);
              },
            ),
            separatorBuilder: (context, index) => 8.verticalSpace,
          )),
    );
  }

  Widget _buildItemView(PointsDetailModel item) {
    int gifNum = item.giftList?.first.giftNum ?? 0;
    return Container(
      width: 368.w,
      height: 60.w,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: COLOR.color_999999.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6.w),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 110.w,
            alignment: Alignment.centerLeft,
            child: TextView(
              text: "${item.rewardName}",
              color: COLOR.color_333333,
              fontSize: 14.sp,
            ),
          ),
          Container(
            width: 100.w,
            alignment: Alignment.center,
            child: TextView(
              text: "-${item.redemptionIntegral}",
              color: COLOR.color_CF5140,
              fontSize: 14.sp,
            ),
          ),
          Container(
            width: 100.w,
            alignment: Alignment.centerRight,
            child: TextView(
              text: Utils.dateFmt(
                  item.rewardTime ?? "", ['yyyy', '.', 'mm', '.', 'dd']),
              color: COLOR.color_666666,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}
