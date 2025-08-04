import 'package:collection/collection.dart';
import 'package:date_format/date_format.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/model/mine/income_detail_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/my_income/income_list_page.dart';
import 'package:pinchage_app/views/mine/my_income/my_income_page_controller.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import '../../../utils/logger.dart';
import '../../../utils/utils.dart';
import '../my_appointment/views/appointment_select_date_dialog.dart';
import 'dialog/select_date_dialog.dart';
import 'income_item_detail_page_controller.dart';

class IncomeItemDetailPage extends StatelessWidget {
  IncomeItemDetailPage({super.key})
      : controller = Get.find<IncomeItemDetailPageController>();
  IncomeItemDetailPageController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBarView(
          titleText: "购买详情",
          isShowBottomLine: true,
        ),
        body: GetBuilder<IncomeItemDetailPageController>(
            init: controller,
            builder: (controller) {
              return EasyRefresh(
                onRefresh: () async => controller.pagingController.refresh(),
                child: PagedListView<int, IncomeDetailModel>(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.w),
                  addAutomaticKeepAlives: true,
                  pagingController: controller.pagingController,
                  builderDelegate: PagedChildBuilderDelegate<IncomeDetailModel>(
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    itemBuilder: (context, item, index) {
                      return _buildItem(item);
                    },
                  ),
                ),
              );
            }));
  }

  _buildItem(IncomeDetailModel item) {
    return Container(
      decoration: BoxDecoration(
          color: COLOR.color_999999.withOpacity(0.1),
          borderRadius: BorderRadius.circular(6.w)),
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 12.w),
      height: 66.w,
      margin: EdgeInsets.only(bottom: 10.w),
      child: Row(
        children: [
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: controller.dataType == 1
                    ? item.buyerNickName ?? ""
                    : item.nickName ?? "",
                color: COLOR.color_333333,
                fontSize: 14.w,
                maxLines: 1,
                fontWeight: FontWeight.w500,
                overflow: TextOverflow.ellipsis,
              ),
              4.verticalSpaceFromWidth,
              TextView(
                text: Utils.dateFmt(item.createdAt ?? '', [
                  'yyyy',
                  '.',
                  'mm',
                  '.',
                  'dd',
                  ' ',
                  'HH',
                  ':',
                  'mm',
                  ':',
                  'ss'
                ]),
                color: COLOR.color_999999,
                fontSize: 12.w,
              ),
            ],
          )),
          5.horizontalSpace,
          TextView(
            text: "+${controller.dataType == 1
                ? item.gold ?? 0
                : item.amount ?? 0}",
            color: COLOR.color_C74E42,
            fontSize: 20.w,
          ),
        ],
      ),
    );
  }
}
