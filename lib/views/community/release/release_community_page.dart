import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bar/app_bar_view.dart';
import 'package:pinchage_app/components/custom_switch_button.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/community/release/release_community_page_controller.dart';

import '../../../assets/styles.dart';
import '../../../components/image_upload/image_upload.dart';
import '../../../components/image_view.dart';
import '../../../components/video_upload/video_upload.dart';
import '../../../generate/app_image_path.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';

class ReleaseCommunityPage extends StatelessWidget {
  ReleaseCommunityPage({
    super.key,
  });

  final ReleaseCommunityPageController logic =
      Get.find<ReleaseCommunityPageController>();

  Widget _buildTitle(String title, {String? subtitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Padding(padding: EdgeInsets.symmetric(horizontal: 7.w)),
        Text(
          title,
          style: kTextStyle(COLOR.color_333333,
              fontsize: 16.w, weight: FontWeight.w500),
        ),
        SizedBox(width: 2.w),
        subtitle == null
            ? const SizedBox.shrink()
            : Text(subtitle,
                style: kTextStyle(COLOR.color_999999,
                    fontsize: 12.w, weight: FontWeight.w500))
      ],
    );
  }

  Widget _buildInput(bool isTitle) {
    return Container(
      width: 368.w,
      height: isTitle ? 74.w : 260.w,
      margin: EdgeInsets.only(bottom: 10.w, left: 16.w, right: 16.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.w),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
          color: COLOR.hexColor('#1A999999'),
          borderRadius: BorderRadius.circular(6.w)),
      child: TextField(
          controller:
              isTitle ? logic.titleTextController : logic.contentTextController,
          maxLines: isTitle ? 1 : null,
          onChanged: (v) {
            isTitle ? logic.params.title = v : logic.params.contentText = v;
          },
          style: TextStyle(color: Colors.black, fontSize: 13.w),
          decoration: InputDecoration(
              contentPadding: EdgeInsets.only(bottom: 12.w),
              hintText: isTitle ? "请填写标题(必填)" : "请输入内容说明(选填)",
              hintStyle:
                  TextStyle(color: COLOR.hexColor('#999999'), fontSize: 15.w),
              enabledBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
              focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))))),
    );
  }

  Widget _buildTopics() {
    // if (logic.topics.isEmpty) return const SizedBox.shrink();
    return Container(
        alignment: Alignment.centerLeft,
        height: 44.w,
        margin: EdgeInsets.fromLTRB(16.w, 10.w, 16.w, 10.w),
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
            color: COLOR.hexColor('#1A999999'),
            borderRadius: BorderRadius.circular(6.w)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
                child: Text(
              '#${logic.topic.value.name?.isEmpty == true ? "选择帖子专题" : logic.topic.value.name ?? ""}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: logic.topic.value.name?.isEmpty == true
                      ? COLOR.color_999999
                      : COLOR.color_333333,
                  fontSize: 15.w,
                  fontWeight: FontWeight.w500),
            )),
            6.horizontalSpace,
            ImageView(
              src: AppImagePath.home_record_arrow,
              width: 12.w,
            ),
          ],
        )).onTap(() async {
      var result = await Get.toNamed(Routes.communityTopicList);
      if (result) logic.update();
    });
  }

  // ignore: non_constant_identifier_names

  Widget _buildImgUp() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTitle('上传图片',
            subtitle: '(最多${logic.pageType.value == 1 ? 8 : 9}张图片，图片最大为1M)'),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
          child: ImageUpload(
            defaultImage: AppImagePath.community_add_image,
            limit: logic.pageType.value == 1 ? 8 : 9,
            success: (v) {
              logic.success(v);
            },
          ),
        )
      ],
    );
  }

  Widget _buildVideoUp() {
    return logic.pageType.value == 1
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              10.verticalSpace,
              _buildTitle('上传视频', subtitle: "（最大100M）"),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.w),
                child: VideoUpload(
                  isVertical: true,
                  defaultImage: AppImagePath.discovery_signin_add_video,
                  success: (v) {
                    logic.videoSucess(v);
                  },
                ),
              )
            ],
          )
        : const SizedBox.shrink();
  }

  Widget _buildPriceInput() {
    return Obx(() => Container(
          width: 368.w,
          height: 44.w,
          margin: EdgeInsets.only(bottom: 10.w, left: 16.w, right: 16.w),
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.w),
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
              color: COLOR.hexColor('#1A999999'),
              borderRadius: BorderRadius.circular(6.w)),
          child: TextField(
              controller: logic.priceController,
              keyboardType: TextInputType.number,
              enabled: !logic.isOpen.value,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))
              ],
              maxLines: 1,
              onChanged: (v) {
                logic.isEditePrice.value = v.isNotEmpty == true;
                if (v.isNotEmpty) {
                  logic.params.price = int.parse(v);
                } else {
                  logic.params.price = 0;
                }
              },
              style: TextStyle(color: COLOR.color_333333, fontSize: 15.w),
              decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(bottom: 12.w),
                  hintText: "请设置视频价格0-20金币，不设置则免费",
                  hintStyle: TextStyle(
                      color: COLOR.hexColor('#999999'),
                      fontSize: 16.w,
                      decoration: logic.isOpen.value
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationColor: COLOR.color_999999),
                  disabledBorder: const UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
                  enabledBorder: const UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
                  focusedBorder: const UnderlineInputBorder(
                      borderSide:
                          BorderSide(color: Color.fromRGBO(0, 0, 0, 0))))),
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBarView(
          titleText: '发布',
          primary: true,
        ),
        backgroundColor: Colors.white,
        body: GetBuilder(
            init: logic,
            builder: (_) {
              return SafeArea(
                child: Flex(
                  direction: Axis.vertical,
                  children: [
                    Expanded(
                      // padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
                      child: CustomScrollView(
                        slivers: [
                          _buildTopics().sliver,
                          _buildInput(true).sliver,
                          _buildInput(false).sliver,
                          _buildPriceInput().sliver,
                          _buildVipSwitch().sliver,
                          _buildImgUp().sliver,
                          _buildVideoUp().sliver,
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          bottom: kIsWeb ? 34.w : 15.w, top: 10.w),
                      child: Container(
                        width: 368.w,
                        height: 44.w,
                        alignment: Alignment.center,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                            color: COLOR.color_C74E42,
                            borderRadius: BorderRadius.circular(20.w)),
                        child: Text(
                          '提交',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 15.w,
                              fontWeight: FontWeight.w500),
                        ),
                      ).onOpaqueTap(() {
                        EasyDebounce.debounce("commit_community",
                            const Duration(milliseconds: 500), () async {
                          logic.publish();
                        });
                      }).marginSymmetric(horizontal: 16.w),
                    ),
                  ],
                ).onTap(() {
                  FocusManager.instance.primaryFocus?.unfocus();
                }),
              );
            }));
  }

  Widget _buildVipSwitch() {
    return Container(
      height: 42.w,
      margin: EdgeInsets.fromLTRB(16.w, 0.w, 16.w, 10.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextView(
            text: "是否VIP观看",
            color: COLOR.color_333333,
            fontSize: 16.w,
          ),
          Obx(() => CustomSwitchButton(
                width: 50.w,
                height: 24.w,
                value: logic.isOpen.value,
                enable: !logic.isEditePrice.value,
                onChanged: (isOpen) {
                  logic.isOpen.value = isOpen;
                },
              ))
        ],
      ),
    );
  }
}
