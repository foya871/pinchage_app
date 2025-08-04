import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/provinces_city/provinces_city_dialog.dart';
import 'package:pinchage_app/components/easy_button.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/multiline_input_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/components/upload/upload_enum.dart';
import 'package:pinchage_app/components/upload/upload_image_video_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/community/city_model.dart';
import 'package:pinchage_app/model/community/province_model.dart';
import 'package:pinchage_app/model/discovery/filter_critera_model.dart';
import 'package:pinchage_app/model/meet/meet_type_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:pinchage_app/views/promotion/publish/publish_controller.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_input_view.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_price_input_view.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_project_dialog.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_type_dialog.dart';
import 'package:tuple/tuple.dart';

class PublishPage extends GetView<PublishController> {
  const PublishPage({super.key});

  void _showTypeDialog() async {
    final result = await PublishSelectTypeDialog(
      controller.types,
    ).show();
    logger.i(result);
    if (result == null) return;
    controller.selectedType.value = result;
    controller.updateText(
      FieldKey.type,
      (result as MeetTypeModel).typeName ?? "",
    );
  }

  void _showProjectDialog() async {
    final result = await PublishSelectProjectDialog(
      options: controller.services,
    ).show();
    logger.i(result);
    if (result == null) return;
    controller.selectedServiceTags.value = result;
    controller.updateText(
      FieldKey.serviceTags,
      (result as List<UserTags>).map((e) => e.tagName).join(" "),
    );
  }

  void _showCityDialog() {
    showBottomSheetCityPicker(
      confirm: (result) {
        controller.selectedProvince.value = ProvinceModel(
          code: result.item1,
          name: result.item2,
        );
        controller.selectedCity.value = CityModel(
          code: result.item3,
          name: result.item4,
        );
        controller.updateText(
          FieldKey.city,
          "${result.item2} ${result.item4}",
        );
      },
    );
  }

  Widget? _buildSelectButton(FieldKey key) {
    final path = _actionImagePath(key);
    if (path == null) {
      return null;
    }
    return ImageView(
      src: path,
      width: 64.w,
      height: 28.w,
    );
  }

  String? _actionImagePath(FieldKey key) {
    switch (key) {
      case FieldKey.city:
        return AppImagePath.promotion_publish_select_city;
      case FieldKey.type:
        return AppImagePath.promotion_publish_select_type;
      case FieldKey.serviceTags:
        return AppImagePath.promotion_publish_select_project;
      case FieldKey.consumption:
        return AppImagePath.promotion_publish_select_consumption_level;
      default:
        return null;
    }
  }

  _showSelectDialog(FieldKey key) {
    switch (key) {
      case FieldKey.city:
        _showCityDialog();
      case FieldKey.type:
        _showTypeDialog();
      case FieldKey.serviceTags:
        _showProjectDialog();
      default:
        break;
    }
  }

  Widget _buildTip() {
    const tip = """
注意：
1.发布的联系方式与详细地址只能写到对应的栏目里面，否则将以封号处理
2.信息要绝对真实、平台会进行核实、入信息虚假则会做封号处理
""";
    return TextView(
      text: tip,
      color: COLOR.color_999999,
      fontSize: 12.w,
    );
  }

  Widget _buildTitle(bool showCircel, String title, String? subtitle) {
    return Row(
      children: [
        if (showCircel)
          Container(
            width: 5.w,
            height: 5.w,
            decoration: const BoxDecoration(
              color: COLOR.color_C74E42,
              shape: BoxShape.circle,
            ),
          ),
        if (showCircel) 9.w.horizontalSpace,
        TextView(
          text: title,
          color: COLOR.color_333333,
          fontSize: 16.w,
        ),
        if (subtitle != null)
          TextView(
            text: subtitle,
            color: COLOR.color_999999,
            fontSize: 12.w,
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
      deleteImageSize: 20.w,
      deleteImagePositioned: Tuple4(-4.w, null, -2.w, null),
      onSuccessCallback: (type, images, video) {
        controller.imagePaths.value = images;
      },
      onErrorCallback: (type, failedModel) {
        SmartDialog.showToast("上传失败，请重新上传");
      },
      uploadingCallBack: (v) {
        // controller.uploading.value = v;
        if (v) {
          SmartDialog.showLoading(
              msg: '媒体文件上传中，请耐心等待!', clickMaskDismiss: false);
        } else {
          SmartDialog.dismiss();
        }
      },
    );
  }

  Widget _buildUploadVideo() {
    return UploadImageVideoView(
      spacing: 5.w,
      width: 119.w,
      height: 114.w,
      type: UploadType.video,
      maxLength: 1,
      addButtonPosition: AddButtonPosition.first,
      deleteImageSize: 20.w,
      deleteImagePositioned: Tuple4(-4.w, null, -2.w, null),
      onSuccessCallback: (type, images, video) {
        controller.videoPath.value = video[0].item2;
      },
      onErrorCallback: (type, failedModel) {
        controller.videoPath.value = '';
        SmartDialog.showToast("上传失败，请重新上传");
      },
      uploadingCallBack: (v) {
        if (v) {
          SmartDialog.showLoading(
              msg: '媒体文件上传中，请耐心等待!', clickMaskDismiss: false);
        } else {
          SmartDialog.dismiss();
        }
      },
    );
  }

  Widget _buildServiceInput() {
    return MultilineInputView(
      height: 160.w,
      backgroundColor: COLOR.color_999999.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(12.w),
      initialText: '',
      textStyle: TextStyle(
        color: COLOR.color_333333,
        fontSize: 15.w,
      ),
      maxLength: 500,
      hintText: '请输入妹子服务特点',
      hintTextStyle: TextStyle(
        color: COLOR.color_999999,
        fontSize: 15.w,
      ),
      onChanged: (text) {
        controller.publishModel.info = text;
      },
    );
  }

  _buildSubmitButton() {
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
      onTap: () async {
        await controller.publish();
      },
    );
  }

  bool _editEnableForKey(FieldKey key) {
    switch (key) {
      case FieldKey.city:
        return false;
      case FieldKey.type:
        return false;
      case FieldKey.serviceTags:
        return false;
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "发布"),
        actions: [
          TextView(
            text: "发布规则",
            color: COLOR.color_666666,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ).paddingRight(17.w).onOpaqueTap(() {
            Get.toNamed(Routes.promotionPublishRules);
          })
        ],
      ),
      body: Obx(() {
        if (controller.price.isEmpty) {
          return Center(
            child: CircularProgressIndicator(
              color: COLOR.loading,
              strokeWidth: 2.w,
            ),
          );
        }
        return KeyboardDismissOnTap(
          child: CustomScrollView(
            slivers: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextView(
                    text: "基础信息",
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w500,
                  ),
                  ...(controller.isMerchant
                          ? controller.merchantPublishValues
                          : controller.basicPublishValues)
                      .map((publish) {
                    if (publish.key == FieldKey.consumption) {
                      return PublishPriceInputView(
                        price: controller.selectedPrice,
                        nightPrice: controller.selectedNightPrice,
                      );
                    }
                    return PublishInputView(
                      editEnable: _editEnableForKey(publish.key),
                      placeholder: publish.placeholder,
                      text: publish.text,
                      rightWidget: _buildSelectButton(publish.key),
                      inputType: publish.inputType,
                    ).onOpaqueTap(() {
                      _showSelectDialog(publish.key);
                    });
                  }),
                  20.w.verticalSpaceFromWidth,
                  TextView(
                    text: "重要信息",
                    color: COLOR.color_333333,
                    fontSize: 18.w,
                    fontWeight: FontWeight.w500,
                  ),
                  ...controller.importantPublishValues.map((publish) {
                    if (publish.key == FieldKey.consumption) {
                      return PublishPriceInputView(
                        price: controller.selectedPrice,
                        nightPrice: controller.selectedNightPrice,
                      );
                    }
                    return PublishInputView(
                      editEnable: _editEnableForKey(publish.key),
                      placeholder: publish.placeholder,
                      text: publish.text,
                      rightWidget: _buildSelectButton(publish.key),
                      inputType: publish.inputType,
                    ).onOpaqueTap(() {
                      _showSelectDialog(publish.key);
                    });
                  }),
                  13.w.verticalSpaceFromWidth,
                  _buildTip(),
                  _buildTitle(true, "照片", "（最多可上传9张）"),
                  20.w.verticalSpaceFromWidth,
                  _buildUploadImages(),
                  20.w.verticalSpaceFromWidth,
                  _buildTitle(
                    false,
                    controller.isMerchant ? "视频认证" : "上传视频",
                    null,
                  ),
                  20.w.verticalSpaceFromWidth,
                  _buildUploadVideo(),
                  20.w.verticalSpaceFromWidth,
                  _buildTitle(true, "服务详情", null),
                  20.w.verticalSpaceFromWidth,
                  _buildServiceInput(),
                  30.w.verticalSpaceFromWidth,
                  _buildSubmitButton(),
                  22.w.verticalSpaceFromWidth,
                ],
              ).sliver,
            ],
          ).paddingOnly(
            top: 18.w,
            left: 16.w,
            right: 16.w,
            bottom: 22.w,
          ),
        );
      }),
    );
  }
}
