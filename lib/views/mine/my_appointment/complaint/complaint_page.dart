import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/multiline_input_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/components/upload/upload_enum.dart';
import 'package:pinchage_app/components/upload/upload_image_video_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/views/mine/my_appointment/complaint/complaint_controller.dart';
import 'package:tuple/tuple.dart';

class ComplaintPage extends GetView<ComplaintController> {
  const ComplaintPage({super.key});

  Widget _buildReason(String title, bool selected) {
    return SizedBox(
      height: 60.w,
      child: Row(
        children: [
          Container(
            width: 5.w,
            height: 5.w,
            decoration: BoxDecoration(
              color: COLOR.color_C74E42,
              borderRadius: BorderRadius.circular(5.w / 2),
            ),
          ),
          9.w.horizontalSpace,
          TextView(
            text: title,
            fontSize: 16.w,
            color: COLOR.color_333333,
          ),
          const Spacer(),
          ImageView(
            src: selected
                ? AppImagePath.discovery_signin_checked_on
                : AppImagePath.discovery_signin_checked_off,
            width: 20.w,
            height: 20.w,
          )
        ],
      ),
    );
  }

  _buildOtherInput() {
    return Obx(
      () => IgnorePointer(
        ignoring: controller.reason.value.apiValue != 4,
        child: MultilineInputView(
          initialText: controller.info.value,
          height: 160.w,
          backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12.w),
          hintText: "请输入其他原因",
          maxLength: 300,
          onChanged: (value) {
            controller.info.value = value;
          },
        ),
      ),
    );
  }

  Widget _buildImageUploadTitle() {
    return Row(
      children: [
        Container(
          width: 5.w,
          height: 5.w,
          decoration: BoxDecoration(
            color: COLOR.color_C74E42,
            borderRadius: BorderRadius.circular(5.w / 2),
          ),
        ),
        9.w.horizontalSpace,
        TextView(
          text: "上传图片",
          fontSize: 16.w,
          color: COLOR.color_333333,
        ),
        TextView(
          text: "（最多可上传3张）",
          fontSize: 12.w,
          color: COLOR.color_999999,
        ),
      ],
    );
  }

  Widget _buildUploadImages() {
    return UploadImageVideoView(
      spacing: 5.w,
      width: 119.w,
      height: 114.w,
      type: UploadType.image,
      addButtonPosition: AddButtonPosition.first,
      maxLength: 3,
      deleteImageSize: 20.w,
      deleteImagePositioned: Tuple4(-4.w, null, -2.w, null),
      onSuccessCallback: (type, images, video) {
        controller.imagePaths.value = images;
      },
    );
  }

  Widget _buildSubmitButton() {
    return EasyButton(
      "提交",
      backgroundColor: COLOR.color_C74E42,
      width: 368.w,
      height: 44.w,
      textStyle: TextStyle(
        color: Colors.white,
        fontSize: 15.w,
      ),
      borderRadius: BorderRadius.circular(44.w / 2),
      onTap: () {
        controller.networkForAddComplaint();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "投诉"),
        bottom: PreferredSize(
          preferredSize: Size.zero,
          child: Divider(
            color: Colors.black.withValues(alpha: 0.15),
            height: 0.5.w,
          ),
        ),
      ),
      body: KeyboardDismissOnTap(
        child: ListView(
          padding: EdgeInsets.only(left: 16.w, right: 16.w),
          children: [
            ...List.generate(controller.reasons.length, (index) {
              final reason = controller.reasons[index];
              return Column(
                children: [
                  Obx(() {
                    final selected =
                        controller.reason.value.apiValue == reason.apiValue;
                    return _buildReason(reason.desc, selected).onOpaqueTap(() {
                      controller.reason.value = reason;
                    });
                  }),
                  if (index != controller.reasons.length - 1)
                    Divider(height: 1.w, color: COLOR.color_EFEFEF),
                ],
              );
            }),
            _buildOtherInput(),
            20.w.verticalSpaceFromWidth,
            _buildImageUploadTitle(),
            18.w.verticalSpaceFromWidth,
            _buildUploadImages(),
            16.w.verticalSpaceFromWidth,
            TextView(
              text: "请上传资源与内容不符合或发布者是骗子的凭证",
              fontSize: 12.w,
              color: COLOR.color_999999,
            ),
            76.w.verticalSpaceFromWidth,
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }
}
