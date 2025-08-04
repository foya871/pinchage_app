import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/home/home_ai_filter_histore_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/home/home_controller.dart';
import 'package:pinchage_app/views/home/records/clear_dialog.dart';
import 'package:pinchage_app/views/home/records/records_controller.dart';

class RecordsPage extends GetView<RecordsController> {
  const RecordsPage({super.key});

  _showClearDialog() {
    ClearDialog(
      title: "清除缓存",
      desc: "确定要清除所有缓存内容吗？此操作不可恢复。",
      onCancel: () {},
      onConfirm: () {
        controller.cleanHistory();
      },
    ).show();
  }

  Widget _buildItem(HomeAIFliterHistoryModel history) {
    return AppBgView(
      backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
      width: 368.w,
      height: 60.w,
      borderRadius: BorderRadius.circular(6.w),
      padding: EdgeInsets.only(left: 10.w, right: 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
            text: "${history.provinceName} ${history.meetUserType}",
            color: COLOR.color_333333,
            fontSize: 14.w,
          ),
          Row(
            spacing: 5.w,
            children: [
              TextView(
                text: "查看详情",
                color: COLOR.color_666666,
                fontSize: 14.w,
              ),
              ImageView(
                src: AppImagePath.home_record_arrow,
                width: 11.w,
                height: 13.w,
                fit: BoxFit.fill,
              )
            ],
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "历史记录"),
        bottom: PreferredSize(
          preferredSize: Size.zero,
          child: Divider(
            color: Colors.black.withValues(
              alpha: 0.15,
            ),
            height: 0,
          ),
        ),
        actions: [
          EasyButton(
            "清空",
            textStyle: TextStyle(
              color: COLOR.color_666666,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            onTap: () {
              _showClearDialog();
            },
          )
        ],
      ),
      body: Obx(
        () => EasyRefresh(
          onRefresh: () => controller.fetchHistoreList(isRefresh: true),
          onLoad: () => controller.fetchHistoreList(isRefresh: false),
          child: ListView.separated(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 11.w,
            ),
            itemBuilder: (context, index) {
              final record = controller.records[index];
              return _buildItem(record).onOpaqueTap(() {
                Get.back();
                final HomePageController homePageController = Get.find();
                homePageController.loadFromHistory(
                    provinceName: record.provinceName ?? "",
                    type: record.meetUserType ?? "",
                    startPrice: record.startPrice ?? 0,
                    endPrice: record.endPrice ?? 0);
              });
            },
            separatorBuilder: (context, index) {
              return 8.verticalSpace;
            },
            itemCount: controller.records.length,
          ),
        ),
      ),
    );
  }
}
