import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/base_refresh/base_refresh_simple_widget.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_data_masonry_grid_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../model/community/meet_user_model.dart';
import '../../../../utils/color.dart';
import 'tea_naked_chat_item_page_controller.dart';

class TeaNakedChatItemPage extends GetView<TeaNakedChatItemPageController> {
  final String classifyId;
  final String classifyTitle;
  const TeaNakedChatItemPage(
      {super.key, required this.classifyId, required this.classifyTitle});

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.find<TeaNakedChatItemPageController>(tag: classifyId);
    controller.onRefresh();
    return Scaffold(
      body: BaseRefreshSimpleWidget(
        controller,
        refreshOnStart: true,
        child: _buildBody(controller),
      ),
    );
  }

  _buildBody(_) {
    return Obx(
      () {
        final data = _.data;
        final dataInited = _.dataInited;
        return NoDataMasonryGridView.count(
          crossAxisCount: 2,
          itemCount: data.length,
          itemBuilder: (ctx, i) {
            MeetUserModel model = data[i];
            return Container(
              width: 180.w,
              height: 281.w,
              decoration: BoxDecoration(
                color: COLOR.hexColor("fffcf9"),
                border: Border.all(color: COLOR.hexColor("f2e9e1")),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(6.w),
                  topRight: Radius.circular(6.w),
                  bottomLeft: Radius.circular(12.w),
                  bottomRight: Radius.circular(12.w),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Stack(
                        children: [
                          ImageView(
                            src: data[i].logo,
                            width: 180.w,
                            height: 212.w,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(6.w),
                              topRight: Radius.circular(6.w),
                            ),
                          ),
                          if (data[i].videoCert == true)
                            Positioned(
                              left: 0,
                              right: 0,
                              top: 0,
                              height: 212.w,
                              child: Container(
                                alignment: Alignment.center,
                                child: ImageView(
                                  src: AppImagePath.discovery_other_play,
                                  width: 30.w,
                                  height: 30.w,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                        ],
                      ),
                      Positioned(
                          left: 6.w,
                          bottom: 9.w,
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 6.w),
                            height: 16.w,
                            decoration: BoxDecoration(
                              color: COLOR.hexColor("f75444"),
                              borderRadius: BorderRadius.circular(2.w),
                            ),
                            child: TextView(
                              text: "${data[i].lockNum}人聊过",
                              style:
                                  TextStyle(fontSize: 10.w, color: COLOR.white),
                            ),
                          )),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data[i].nickName ?? "",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 13.w,
                            color: COLOR.color_333333,
                            fontWeight: FontWeight.w500),
                      ),
                      TextView(
                        text:
                            '年龄${data[i].age ?? ''} 身高${data[i].heightNum ?? ''}cm ${data[i].bust ?? ''}罩杯',
                        style: TextStyle(
                            fontSize: 10.w, color: COLOR.color_666666),
                      ),
                      TextView(
                        text: "#${model.meetUserType!.isNotEmpty ? model.meetUserType : '御姐诱惑'}",
                        style: TextStyle(
                            fontSize: 10.w,
                            color: COLOR.color_c74e42,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ).marginOnly(top: 5.w, left: 10.w, right: 10.w),
                ],
              ),
            ).onOpaqueTap(() {
              Get.toMeetGirlUserDetail(meetUserId: data[i].meetUserId ?? 0);
            });
          },
          noData: dataInited,
          crossAxisSpacing: 8.w,
          mainAxisSpacing: 8.w,
          emptyWidget: const NoData.empty(),
        ).marginOnly(left: 14.w, right: 14.w, top: 10.w);
      },
    );
  }
}
