import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/discovery/pin_cha/tea_naked_chat/join_chat_page_controllder.dart';

import '../../../../components/diolog/provinces_city/provinces_city_dialog.dart';
import '../../../../components/image_upload/image_upload.dart';
import '../../../../components/image_view.dart';
import '../../../../components/video_upload/video_upload.dart';
import '../../../../generate/app_image_path.dart';

class JoinChatPage extends StatefulWidget {
  const JoinChatPage({super.key});

  @override
  State<JoinChatPage> createState() => _JoinChatPageState();
}

class _JoinChatPageState extends State<JoinChatPage> {
  final controller = Get.find<JoinChatPageControllder>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: AppBarView(
        isShowBottomLine: true,
        titleText: '裸聊入驻',
      ),
      body: Container(
        padding: EdgeInsets.only(top: 16.w, left: 16.w, right: 16.w),
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    return GetBuilder<JoinChatPageControllder>(
      assignId: true,
      builder: (_) {
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: TextView(
                text: '基本信息',
                fontSize: 18.w,
                color: COLOR.color_333333,
                fontWeight: FontWeight.w600,
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 60.w,
                    width: 368.w,
                    alignment: Alignment.bottomLeft,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: COLOR.color_e6dfda,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.titleController,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 15.w,
                            color: COLOR.color_333333,
                          ),
                          decoration: InputDecoration(
                            hintText: '请输入标题 (20字以内)',
                            hintStyle: TextStyle(
                              fontSize: 15.w,
                              color: COLOR.color_999999,
                            ),
                            border: InputBorder.none,
                          ),
                        ))
                      ],
                    ),
                  ),
                  Container(
                    height: 60.w,
                    width: 368.w,
                    alignment: Alignment.bottomLeft,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: COLOR.color_e6dfda,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.cityController,
                          maxLines: 1,
                          readOnly: true,
                          style: TextStyle(
                            fontSize: 15.w,
                            color: COLOR.color_333333,
                          ),
                          decoration: InputDecoration(
                            hintText: '请输入城市',
                            hintStyle: TextStyle(
                              fontSize: 15.w,
                              color: COLOR.color_999999,
                            ),
                            border: InputBorder.none,
                          ),
                        )),
                        ImageView(
                          src: AppImagePath.discovery_signin_location,
                          width: 64.w,
                          height: 28.w,
                        ).onOpaqueTap(() {
                          showBottomSheetCityPicker(
                            confirm: (result) {
                              controller.cityController.text = result.item4;
                              controller.provinceName.value = result.item2;
                            },
                          );
                        })
                      ],
                    ),
                  ),
                  Container(
                    height: 60.w,
                    width: 368.w,
                    alignment: Alignment.bottomLeft,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: COLOR.color_e6dfda,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.ageController,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 15.w,
                            color: COLOR.color_333333,
                          ),
                          decoration: InputDecoration(
                            hintText: '请输入年龄（例:25岁）',
                            hintStyle: TextStyle(
                              fontSize: 15.w,
                              color: COLOR.color_999999,
                            ),
                            border: InputBorder.none,
                          ),
                        ))
                      ],
                    ),
                  ),
                  Container(
                    height: 60.w,
                    width: 368.w,
                    alignment: Alignment.bottomLeft,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: COLOR.color_e6dfda,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.heightController,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 15.w,
                            color: COLOR.color_333333,
                          ),
                          decoration: InputDecoration(
                            hintText: '请输入身高(例:170cm)',
                            hintStyle: TextStyle(
                              fontSize: 15.w,
                              color: COLOR.color_999999,
                            ),
                            border: InputBorder.none,
                          ),
                        ))
                      ],
                    ),
                  ),
                  Container(
                    height: 60.w,
                    width: 368.w,
                    alignment: Alignment.bottomLeft,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: COLOR.color_e6dfda,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.cupController,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 15.w,
                            color: COLOR.color_333333,
                          ),
                          decoration: InputDecoration(
                            hintText: '请输入罩杯:(例:D罩杯)',
                            hintStyle: TextStyle(
                              fontSize: 15.w,
                              color: COLOR.color_999999,
                            ),
                            border: InputBorder.none,
                          ),
                        ))
                      ],
                    ),
                  ),
                  Container(
                    height: 60.w,
                    width: 368.w,
                    alignment: Alignment.bottomLeft,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: COLOR.color_e6dfda,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.serviceTime,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 15.w,
                            color: COLOR.color_333333,
                          ),
                          decoration: InputDecoration(
                            hintText: '请输入营业时间（例:早上11点-晚上11点）',
                            hintStyle: TextStyle(
                              fontSize: 15.w,
                              color: COLOR.color_999999,
                            ),
                            border: InputBorder.none,
                          ),
                        ))
                      ],
                    ),
                  ),
                  Container(
                    height: 60.w,
                    width: 368.w,
                    padding: EdgeInsets.only(bottom: 10.w),
                    alignment: Alignment.bottomLeft,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: COLOR.color_e6dfda,
                        ),
                      ),
                    ),
                    child: Obx(() {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          dot(),
                          TextView(
                            text: '是否露脸',
                            fontSize: 15.w,
                            color: COLOR.color_333333,
                          ),
                          Expanded(
                              child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Row(children: [
                                TextView(
                                  text: '是',
                                  fontSize: 15.w,
                                  color: COLOR.color_333333,
                                ),
                                SizedBox(width: 8.w),
                                ImageView(
                                  src: controller.showFace.value
                                      ? AppImagePath.discovery_signin_checked_on
                                      : AppImagePath
                                          .discovery_signin_checked_off,
                                  width: 20.w,
                                  height: 20.w,
                                ).onOpaqueTap(() {
                                  controller.showFace.value =
                                      !controller.showFace.value;
                                })
                              ]),
                              SizedBox(width: 20.w),
                              Row(children: [
                                TextView(
                                  text: '否',
                                  fontSize: 15.w,
                                  color: COLOR.color_333333,
                                ),
                                SizedBox(width: 8.w),
                                ImageView(
                                  src: controller.showFace.value
                                      ? AppImagePath
                                          .discovery_signin_checked_off
                                      : AppImagePath
                                          .discovery_signin_checked_on,
                                  width: 20.w,
                                  height: 20.w,
                                ).onOpaqueTap(() {
                                  controller.showFace.value =
                                      !controller.showFace.value;
                                })
                              ])
                            ],
                          ))
                        ],
                      );
                    }),
                  ),
                  Row(
                    children: [
                      dot(),
                      TextView(
                        text: '重要信息',
                        fontSize: 15.w,
                        color: COLOR.color_333333,
                      ),
                    ],
                  ).paddingTop(24.w),
                  Container(
                    height: 60.w,
                    width: 368.w,
                    alignment: Alignment.bottomLeft,
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: COLOR.color_e6dfda,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.contactController,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 15.w,
                            color: COLOR.color_333333,
                          ),
                          decoration: InputDecoration(
                            hintText: '请输入联系方式(例:微信21464466)',
                            hintStyle: TextStyle(
                              fontSize: 15.w,
                              color: COLOR.color_999999,
                            ),
                            border: InputBorder.none,
                          ),
                        ))
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      dot(),
                      TextView(
                        text: '照片',
                        fontSize: 15.w,
                        color: COLOR.color_333333,
                      ),
                      TextView(
                        text: '（最多可上传9张）',
                        fontSize: 12.w,
                        color: COLOR.color_999999,
                      ),
                    ],
                  ).paddingTop(24.w),
                  ImageUpload(
                    defaultImage: AppImagePath.discovery_signin_add_image,
                    success: (result) {
                      controller.addImages(result);
                    },
                  ).marginTop(20.w),
                  Row(
                    children: [
                      // dot(),
                      TextView(
                        text: '上传视频',
                        fontSize: 15.w,
                        color: COLOR.color_333333,
                      ),
                    ],
                  ).marginTop(24.w),
                  VideoUpload(
                    defaultImage: AppImagePath.discovery_signin_add_video,
                    isVertical: true,
                    success: (result) {
                      controller.addVideo(result);
                    },
                  ).marginTop(20.w),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TextView(
                        text: '服务时间',
                        fontSize: 18.w,
                        fontWeight: FontWeight.w600,
                        color: COLOR.color_333333,
                      ),
                      TextView(
                        text: '(10分钟为必填项)',
                        fontSize: 13.w,
                        color: COLOR.color_666666,
                      ).marginLeft(5.w),
                    ],
                  ).marginTop(20.w),
                  Column(
                    children: _buildServiceTime(),
                  )
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TextView(
                        text: '服务项目',
                        fontSize: 18.w,
                        fontWeight: FontWeight.w600,
                        color: COLOR.color_333333,
                      ),
                      TextView(
                        text: '(选填项)',
                        fontSize: 13.w,
                        color: COLOR.color_666666,
                      ).marginLeft(5.w),
                    ],
                  ).marginTop(20.w),
                  Column(
                    children: _buildServiceProject(),
                  )
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 44.w,
                width: 368.w,
                margin: EdgeInsets.only(top: 10.w),
                decoration: BoxDecoration(
                  color: COLOR.color_c74e42,
                  borderRadius: BorderRadius.circular(22.w),
                ),
                alignment: Alignment.center,
                child: TextView(
                  text: '提交',
                  fontSize: 15.w,
                  fontWeight: FontWeight.w600,
                  color: COLOR.white,
                ),
              ).onOpaqueTap(() {
                controller.submit();
              }),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: ScreenUtil().bottomBarHeight <= 0
                    ? 20.w
                    : ScreenUtil().bottomBarHeight,
              ),
            )
          ],
        );
      },
    );
  }

  dot() {
    return Container(
      width: 5.w,
      height: 5.w,
      margin: EdgeInsets.only(right: 8.w),
      decoration: const BoxDecoration(
        color: COLOR.color_c74e42,
        shape: BoxShape.circle,
      ),
    );
  }

  _buildServiceTime() {
    return controller.serviceTimeList.map((e) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
            text: "${e.item1}分钟",
            fontSize: 16.w,
            color: COLOR.color_333333,
          ),
          Container(
            width: 290.w,
            height: 40.w,
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
              color: COLOR.color_999999.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(8.w),
            ),
            child: TextFormField(
              textAlign: TextAlign.right,
              controller: e.item2,
              style: TextStyle(
                fontSize: 16.w,
                color: COLOR.color_333333,
              ),
              decoration: InputDecoration(
                contentPadding: EdgeInsets.only(right: 10.w, bottom: 10),
                border: InputBorder.none,
                hintText: e.item3,
                hintStyle: TextStyle(
                  fontSize: 12.w,
                  color: COLOR.color_999999,
                ),
              ),
            ),
          ),
        ],
      ).marginTop(13.w);
    }).toList();
  }

  _buildServiceProject() {
    List<Widget> widgets = [];
    for (var i = 0; i < controller.serviceProjectList.length; i++) {
      var item = controller.serviceProjectList[i];
      widgets.add(Container(
        width: 368.w,
        height: 40.w,
        padding: EdgeInsets.only(left: 15.w, right: 15.w),
        margin: EdgeInsets.only(top: 10.w),
        decoration: BoxDecoration(
          color: item.item2
              ? COLOR.color_c74e42
              : COLOR.color_999999.withValues(alpha: .1),
          borderRadius: BorderRadius.circular(8.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextView(
              text: item.item1,
              fontSize: 15.w,
              color: item.item2 ? COLOR.white : COLOR.color_333333,
            ),
            Row(
              children: [
                TextView(
                  text: "${item.item3}金币",
                  fontSize: 15.w,
                  color: item.item2 ? COLOR.white : COLOR.color_333333,
                ),
                SizedBox(width: 10.w),
                ImageView(
                  src: item.item2
                      ? AppImagePath.discovery_signin_icon_on
                      : AppImagePath.discovery_signin_checked_off,
                  width: 20.w,
                  height: 20.w,
                ),
              ],
            )
          ],
        ),
      ).onOpaqueTap(() {
        controller.updateServiceProject(i);
      }));
    }
    return widgets;
  }
}
