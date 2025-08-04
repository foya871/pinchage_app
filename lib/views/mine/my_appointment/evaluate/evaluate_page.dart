import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/multiline_input_view.dart';
import 'package:pinchage_app/components/star_rate/simple_star_rating.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/components/upload/upload_enum.dart';
import 'package:pinchage_app/components/upload/upload_image_video_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:pinchage_app/views/mine/my_appointment/evaluate/evaluate_controller.dart';
import 'package:tuple/tuple.dart';

class EvaluatePage extends GetView<EvaluateController> {
  const EvaluatePage({super.key});

  Widget _buildScores() {
    return AppBgView(
      height: 86.w,
      backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(12.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 15.w,
        children: [
          _buildScoreItem(
            AppImagePath.mine_appearance,
            "妹子颜值",
            controller.appearanceLevel,
          ),
          _buildScoreItem(
            AppImagePath.mine_serve,
            "服务质量",
            controller.serveLevel,
          ),
        ],
      ),
    );
  }

  Widget _buildScoreItem(
    String iconName,
    String title,
    RxDouble selectedRating,
  ) {
    return Row(
      children: [
        ImageView(
          src: iconName,
          width: 17.w,
          height: 17.w,
        ),
        6.w.horizontalSpace,
        TextView(
          text: title,
          color: COLOR.color_333333,
          fontSize: 15.w,
        ),
        20.w.horizontalSpace,
        SimpleStarRating(
          rating: selectedRating.value,
          isReadOnly: false,
          size: 17.w,
          spacing: 10.w,
          allowHalfRating: false,
          filledIcon: ImageView(
              src: AppImagePath.discovery_star_select,
              width: 17.w,
              height: 16.w),
          nonFilledIcon: ImageView(
              src: AppImagePath.discovery_star_unselect,
              width: 17.w,
              height: 16.w),
          onRated: (rating) {
            logger.i(rating);
            selectedRating.value = rating ?? 0;
          },
        ),
      ],
    );
  }

  _buildOtherInput() {
    return Obx(
      () => MultilineInputView(
        initialText: controller.info.value,
        height: 160.w,
        backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.w),
        hintText: "请输入评价",
        maxLength: 200,
        onChanged: (value) {
          controller.info.value = value;
        },
      ),
    );
  }

  Widget _buildImageUploadTitle() {
    return Row(
      children: [
        TextView(
          text: "上传图片",
          fontSize: 16.w,
          color: COLOR.color_333333,
        ),
        TextView(
          text: "（最多可上传3张，每张最大1M）",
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
      uploadingCallBack: (v) {
        // controller.uploading.value = uploading;
        if (v) {
          SmartDialog.showLoading(
              msg: '媒体文件上传中，请耐心等待!', clickMaskDismiss: false);
        } else {
          SmartDialog.dismiss();
        }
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
        controller.networkForAddFeedback();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "评价"),
        bottom: PreferredSize(
          preferredSize: Size.zero,
          child: Divider(
            color: Colors.black.withValues(alpha: 0.15),
            height: 0.5.w,
          ),
        ),
      ),
      body: SafeArea(
        child: KeyboardDismissOnTap(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              10.w.verticalSpaceFromWidth,
              _buildScores(),
              10.w.verticalSpaceFromWidth,
              _buildOtherInput(),
              23.w.verticalSpaceFromWidth,
              _buildImageUploadTitle(),
              20.w.verticalSpaceFromWidth,
              _buildUploadImages(),
              const Spacer(),
              _buildSubmitButton(),
            ],
          ).paddingHorizontal(16.w),
        ),
      ),
    );
  }
}
