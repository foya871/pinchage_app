import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../model/discovery/report_model.dart';
import 'tea_report_controller.dart';
import 'tea_report_item_cell.dart';

class TeaReportPage extends StatelessWidget {
  TeaReportPage({super.key});

  final TeaReportController controller = Get.put(TeaReportController());

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: RefreshIndicator(
          child: PagedListView<int, ReportModel>.separated(
            padding: EdgeInsets.only(top: 7.w),
            addAutomaticKeepAlives: true,
            pagingController: controller.pagingController,
            builderDelegate: PagedChildBuilderDelegate<ReportModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                return TeaReportItemCell(model: item);
              },
            ),
            separatorBuilder: (BuildContext context, int index) => SizedBox(
              height: 10.w,
            ),
          ),
          onRefresh: () async {
            controller.pagingController.refresh();
          }),
    );
  }
}
