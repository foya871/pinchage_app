import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/model/community/activity_list_page_model.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_widget.dart';
import 'package:pinchage_app/components/no_more/no_data_scroll_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'activity_list_detail_page_controller.dart';

class ActivityListDetailPage extends StatefulWidget {
  const ActivityListDetailPage({super.key});

  @override
  _ActivityListDetailPageState createState() => _ActivityListDetailPageState();
}

class _ActivityListDetailPageState extends State<ActivityListDetailPage> {
  final controller = Get.find<ActivityListDetailPageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(
        title: Obx(() => TextView(
              text: controller.title.value,
              color: COLOR.color_333333,
              fontSize: 16.w,
              fontWeight: FontWeight.w600,
            )),
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return BaseRefreshWidget(
      controller,
      refreshOnStart: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Obx(
          () {
            return controller.activityListPageModel.value != null
                ? SingleChildScrollView(
                    child: Column(
                      children: [
                        buildItem(controller.activityListPageModel.value),
                      ],
                    ),
                  )
                : const NoDataScrollView();
          },
        ),
      ),
    );
  }

  Widget buildItem(ActivityListPageModel list) {
    return Container(
      margin: EdgeInsets.only(top: 18.w),
      child: Column(
        children: [
          Container(
            decoration:
                BoxDecoration(borderRadius: BorderRadius.circular(12.w)),
            width: 368.w,
            height: 120.w,
            child: ImageView(
              src: list.coverPicture ?? "",
              borderRadius: BorderRadius.circular(12.w),
              width: 368.w,
              height: 120.w,
              defaultPlace: AppImagePath.app_default_placeholder,
            ),
          ),
        ],
      ),
    );
  }
}
