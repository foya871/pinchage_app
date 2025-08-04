import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:pinchage_app/utils/extension.dart';

import '../../../../../components/diolog/provinces_city/provinces_city_dialog.dart';
import '../../../../../components/image_view.dart';
import '../../../../../components/text_view.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../routes/routes.dart';
import '../../../../../utils/color.dart';
import 'private_release_controller.dart';

class PrivateReleasePage extends StatelessWidget {
  PrivateReleasePage({super.key});

  final PrivateReleaseController controller =
      Get.put(PrivateReleaseController());

  /// 红点装饰
  Widget dot() {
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

  /// 输入框装饰
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontSize: 15.w,
        color: COLOR.color_999999,
      ),
      border: InputBorder.none,
      counterText: '',
    );
  }

  /// 输入框样式
  TextStyle _inputStyle() {
    return TextStyle(
      fontSize: 15.w,
      color: COLOR.color_333333,
    );
  }

  /// 输入框容器
  Widget _buildInputContainer({
    required Widget child,
    double height = 60,
  }) {
    return Container(
      height: height.w,
      width: 368.w,
      alignment: Alignment.bottomLeft,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: COLOR.color_e6dfda,
          ),
        ),
      ),
      child: child,
    );
  }

  /// 标题行
  Widget _buildTitleRow(String title) {
    return Row(
      children: [
        dot(),
        TextView(
          text: title,
          fontSize: 16.w,
          color: COLOR.color_333333,
        ),
      ],
    ).marginBottom(17.w);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('发布需求'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.w),
          child: Divider(
            height: 1.w,
            color: COLOR.color_F0F0F0,
          ),
        ),
        actions: [
          TextView(
                  text: '玩法规则',
                  fontSize: 14.w,
                  color: COLOR.color_666666,
                  fontWeight: FontWeight.w600)
              .marginRight(17.w)
              .onOpaqueTap(() {
            Get.toNamed(Routes.privateCustomPlayRule);
          }),
        ],
      ),
      body: Container(
        padding: EdgeInsets.only(top: 10.w, left: 16.w, right: 16.w),
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    return GetBuilder<PrivateReleaseController>(
      init: controller,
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 标题输入框
                  _buildInputContainer(
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.titleController,
                          focusNode: controller.titleFocusNode,
                          maxLength: 20,
                          onTapOutside: (value) =>
                              controller.titleFocusNode.unfocus(),
                          maxLines: 1,
                          style: _inputStyle(),
                          decoration: _inputDecoration('请输入标题 (20字以内)'),
                        ))
                      ],
                    ),
                  ),

                  // 城市选择
                  _buildInputContainer(
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.cityController,
                          focusNode: controller.cityFocusNode,
                          maxLines: 1,
                          readOnly: true,
                          style: _inputStyle(),
                          decoration: _inputDecoration('请选择城市'),
                        )),
                        ImageView(
                          src: AppImagePath.discovery_signin_location,
                          width: 64.w,
                          height: 28.w,
                        ).onOpaqueTap(() {
                          showBottomSheetCityPicker(
                            confirm: (result) {
                              controller.city = result.item4;
                              controller.province = result.item2;
                              controller.cityController.text =
                                  '${controller.province} / ${controller.city}';
                            },
                          );
                        })
                      ],
                    ),
                  ),

                  // 地址输入框
                  _buildInputContainer(
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.addressController,
                          focusNode: controller.addressFocusNode,
                          onTapOutside: (value) =>
                              controller.addressFocusNode.unfocus(),
                          maxLines: 1,
                          style: _inputStyle(),
                          decoration: _inputDecoration('请输入详细地址'),
                        ))
                      ],
                    ),
                  ),

                  // 预算输入框
                  _buildInputContainer(
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.budgetController,
                          focusNode: controller.budgetFocusNode,
                          onTapOutside: (value) =>
                              controller.budgetFocusNode.unfocus(),
                          maxLines: 1,
                          style: _inputStyle(),
                          decoration: _inputDecoration('消费预算（例:1000-5000）'),
                        ))
                      ],
                    ),
                  ).marginBottom(24.w),

                  // 需求类型
                  _buildTitleRow('需求类型'),
                  Wrap(
                    spacing: 10.w,
                    runSpacing: 8.w,
                    children: controller.typeList.mapIndexed((index, e) {
                      return Container(
                        height: 40.w,
                        width: 116.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: e == controller.type
                              ? COLOR.color_c74e42
                              : COLOR.color_999999.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6.w),
                        ),
                        child: TextView(
                            text: e,
                            fontSize: 15.w,
                            color: e == controller.type
                                ? COLOR.white
                                : COLOR.color_999999),
                      ).onOpaqueTap(() {
                        controller.type = e;
                        controller.privateType = index;
                        controller.update();
                      });
                    }).toList(),
                  ).marginBottom(24.w),

                  // 重要信息
                  _buildTitleRow('重要信息'),
                  _buildInputContainer(
                    height: 52,
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.contactController,
                          focusNode: controller.contactFocusNode,
                          onTapOutside: (value) =>
                              controller.contactFocusNode.unfocus(),
                          maxLines: 1,
                          style: _inputStyle(),
                          decoration: _inputDecoration('请输入联系方式(例:微信21464466)'),
                        ))
                      ],
                    ),
                  ).marginBottom(24.w),

                  // 具体说明
                  _buildTitleRow('具体说明'),
                  Container(
                    height: 160.w,
                    width: 368.w,
                    decoration: BoxDecoration(
                      color: COLOR.color_999999.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.all(Radius.circular(6.w)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: controller.descriptionController,
                            focusNode: controller.descriptionFocusNode,
                            onTapOutside: (value) =>
                                controller.descriptionFocusNode.unfocus(),
                            maxLength: 100,
                            maxLines: null,
                            onChanged: (value) {
                              controller.update();
                            },
                            style: _inputStyle(),
                            decoration: _inputDecoration('请输入具体说明').copyWith(
                              contentPadding: EdgeInsets.only(
                                  top: 16.w,
                                  bottom: 16.w,
                                  left: 14.w,
                                  right: 10.w),
                              counterText: '',
                            ),
                          ),
                        ),
                        TextView(
                                text:
                                    '${controller.descriptionController.text.length}/100',
                                fontSize: 14.w,
                                color: COLOR.color_999999)
                            .marginOnly(right: 10.w, bottom: 8.w),
                      ],
                    ),
                  ).marginBottom(24.w),

                  // 预约金额
                  _buildTitleRow('预约金额'),
                  _buildInputContainer(
                    height: 52,
                    child: Row(
                      children: [
                        dot(),
                        Expanded(
                            child: TextFormField(
                          controller: controller.amountController,
                          focusNode: controller.amountFocusNode,
                          keyboardType: TextInputType.number,
                          onTapOutside: (value) =>
                              controller.amountFocusNode.unfocus(),
                          maxLines: 1,
                          style: _inputStyle(),
                          decoration: _inputDecoration('请输入金额 (最低100金币，上不封顶)'),
                        ))
                      ],
                    ),
                  ).marginBottom(30.w),

                  // 提示文本
                  TextView(
                          text: '温馨提示：有效期7天，若无人接单超过时间返还预约金',
                          fontSize: 13.w,
                          color: COLOR.color_999999)
                      .marginBottom(14.w),
                  // 提交按钮
                  Container(
                    height: 44.w,
                    width: 368.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: COLOR.color_c74e42,
                      borderRadius: BorderRadius.circular(22.w),
                    ),
                    child: TextView(
                        text: '提交',
                        fontSize: 15.w,
                        color: COLOR.white,
                        fontWeight: FontWeight.w600),
                  ).onOpaqueTap(() {
                    controller.submit();
                  }),
                  const SizedBox(height: kBottomNavigationBarHeight),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
