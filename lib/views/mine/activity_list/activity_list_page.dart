import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_widget.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/no_more/no_data_scroll_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/community/activity_list_page_model.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../utils/utils.dart';
import 'activity_list_page_controller.dart';

class ActivityListPage extends StatefulWidget {
  const ActivityListPage({super.key});

  @override
  _ActivityListPageState createState() => _ActivityListPageState();
}

class _ActivityListPageState extends State<ActivityListPage> {
  final controller = Get.find<ActivityListPageController>();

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
            return controller.list.isNotEmpty
                ? ListView.builder(
                    itemCount: controller.list.length,
                    itemBuilder: (context, index) {
                      return buildItem(controller.list[index]);
                    },
                  )
                : const NoDataScrollView();
          },
        ),
      ),
    );
  }

  Widget buildItem(ActivityListPageModel model) {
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
              src: model.coverPicture ?? "",
              borderRadius: BorderRadius.circular(12.w),
              width: 368.w,
              height: 120.w,
              defaultPlace: AppImagePath.app_default_placeholder,
            ),
          ),
          12.verticalSpace,
          Row(
            children: [
              Icon(
                Icons.access_time_rounded,
                size: 16.w,
              ),
              4.horizontalSpace,
              TextView(
                  text: Utils.dateFmt(model.actStartAt ?? '', [
                    'yyyy',
                    '.',
                    'mm',
                    '.',
                    'dd',
                    ' ',
                  ]),
                  fontSize: 10.w,
                  color: COLOR.color_999999),
              TextView(text: " - ", fontSize: 10.w, color: COLOR.color_999999),
              TextView(
                  text: Utils.dateFmt(model.actEndAt ?? '', [
                    'yyyy',
                    '.',
                    'mm',
                    '.',
                    'dd',
                    ' ',
                  ]),
                  fontSize: 10.w,
                  color: COLOR.color_999999),
            ],
          )
        ],
      ),
    ).onOpaqueTap(() => jumpExternalAddress(model.actUrl ?? '', null));
  }
}
