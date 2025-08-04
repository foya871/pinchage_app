import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_more.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/utils.dart';

import '../../../../model/mine/record_model.dart';
import 'recharge_record_page_controller.dart';

class RechargeRecordPage extends GetView<RechargeRecordPageController> {
  const RechargeRecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('充值记录')),
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return EasyRefresh(
      controller: controller.refreshController,
      refreshOnStart: true,
      onRefresh: () async {
        controller.getHttpData(isRefresh: true);
      },
      onLoad: () async {
        controller.getHttpData(isRefresh: false);
      },
      child: PagedListView.separated(
        pagingController: controller.pagingController,
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 20.w),
        builderDelegate: PagedChildBuilderDelegate<RecordModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, value, index) => _buildItemView(value),
        ),
        separatorBuilder: (context, index) => Container(
          height: 0.5.w,
          color: COLOR.black.withValues(alpha: 0.1),
        ),
      ),
    );
  }

  _buildItemView(RecordModel item) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: item.desc ?? '',
                fontSize: 16.w,
                color: COLOR.color_333333,
              ),
              8.verticalSpace,
              TextView(
                text: Utils.dateFmtWith(
                  item.createdAt ?? "",
                  ['yyyy', '-', 'mm', '-', 'dd', ' ', 'HH', ':', 'nn'],
                ),
                fontSize: 12.w,
                color: COLOR.color_999999,
              ),
            ],
          ),
        ),
        20.horizontalSpace,
        TextView(
          text: '${item.mark == 1 ? '+' : '-'}${item.amount}',
          fontSize: 16.w,
          color: COLOR.themeSelectedColor,
          fontWeight: FontWeight.w500,
        ),
      ],
    ).marginSymmetric(vertical: 15.w);
  }
}
