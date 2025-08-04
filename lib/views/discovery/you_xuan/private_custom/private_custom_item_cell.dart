import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/image_view.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../routes/routes.dart';
import '../../../../utils/app_utils.dart';
import '../../../../utils/color.dart';
import '../../../../model/discovery/private_custom_model.dart';

class PrivateCustomItemCell extends StatelessWidget {
  const PrivateCustomItemCell({super.key, required this.model});
  final PrivateCustomModel model;

  /// 构建状态标签
  Widget _buildStatusTag() {
    Color bgColor = COLOR.color_C74E42;
    String msg = '';
    if (model.status?.value == 0) {
      // 待接单
      bgColor = COLOR.color_C74E42;
      msg = '待接单 已交预约金${model.price}';
    } else if (model.status?.value == 1) {
      // 已接单
      bgColor = COLOR.color_6BB95C;
      msg = '进行中 已交预约金${model.price}';
    } else if (model.status?.value == 2) {
      // 已完成
      bgColor = COLOR.color_B6ACAC;
      msg = '已完成 已交预约金${model.price}';
    }
    return Container(
      height: 20.w,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(12.w),
          bottomLeft: Radius.circular(12.w),
        ),
      ),
      child: Text(
        msg,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 11.w,
        ),
      ),
    );
  }

  /// 构建基本信息
  Widget _buildBaseInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: '${model.province}>${model.city}',
          fontSize: 14.w,
          color: COLOR.color_333333,
          fontWeight: FontWeight.w600,
          overflow: TextOverflow.ellipsis,
        ).marginOnly(bottom: 5.w),
        Text(
          model.title!,
          style: TextStyle(
            fontSize: 13.w,
            color: COLOR.color_666666,
            fontWeight: FontWeight.w600,
          ),
        ).marginOnly(bottom: 5.w),
        TextView(
          text: '类型：${AppUtils.queryPrivateType(model.privateType!)}',
          fontSize: 12.w,
          color: COLOR.color_666666,
        ).marginOnly(bottom: 5.w),
        TextView(
          text: '地址：${model.address}',
          fontSize: 12.w,
          color: COLOR.color_666666,
        ).marginOnly(bottom: 5.w),
      ],
    );
  }

  /// 构建价格信息
  Widget _buildPriceInfo() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        TextView(
          text: '价格：',
          fontSize: 12.w,
          color: COLOR.color_666666,
        ),
        TextView(
          text: model.consumption ?? '',
          fontSize: 12.w,
          fontWeight: FontWeight.w500,
          color: COLOR.color_E0A75D,
        )
      ],
    ).marginBottom(5.w);
  }

  /// 构建说明信息
  Widget _buildDescription() {
    return Text(
      '说明：${model.instructions}',
      maxLines: 2,
      style: TextStyle(
        fontSize: 12.w,
        color: COLOR.color_666666,
        overflow: TextOverflow.ellipsis,
        fontWeight: FontWeight.w500,
      ),
    ).marginOnly(bottom: 14.w);
  }

  /// 构建底部状态栏
  Widget _buildBottomStatus() {
    if (model.status?.value == 2) {
      //已完成
      return Container(
        height: 36.w,
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: COLOR.color_E0A75D,
          borderRadius: BorderRadius.circular(6.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ImageView(
                  src: '',
                  width: 30.w,
                  height: 30.w,
                  borderRadius: BorderRadius.circular(15.w),
                  defaultPlace: AppImagePath.app_default_avatar,
                ).marginRight(10.w),
                Text(
                  '经纪人·红双喜',
                  style: TextStyle(color: COLOR.white, fontSize: 13.w),
                )
              ],
            ),
            Text(
              '完成时间：2024.12.14',
              style: TextStyle(color: COLOR.white, fontSize: 12.w),
            )
          ],
        ),
      );
    } else if (model.status?.value == 1) {
      // 进行中
      return Container(
        height: 36.w,
        margin: EdgeInsets.symmetric(horizontal: 10.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: COLOR.color_C74E42,
          borderRadius: BorderRadius.circular(6.w),
        ),
        child: Text(
          '双方洽谈中 ',
          style: TextStyle(color: COLOR.white, fontSize: 13.w),
        ),
      );
    } else if (model.status?.value == 0) {
      // 待接单
      return Container(
        height: 36.w,
        margin: EdgeInsets.symmetric(horizontal: 10.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: COLOR.color_C74E42,
          borderRadius: BorderRadius.circular(6.w),
        ),
        child: Text(
          '立即抢单 剩余时间：${AppUtils.queryRemainingTime(model.endTime ?? '')}',
          style: TextStyle(color: COLOR.white, fontSize: 13.w),
        ),
      );
    }
    return SizedBox.shrink(); // 已取消
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.w),
        image: const DecorationImage(
          image: AssetImage(AppImagePath.discovery_pravitecustom_bg),
          fit: BoxFit.fill,
        ),
        border: Border.all(
          color: COLOR.color_F3EEEA,
          width: 1.w,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            children: [
              const Spacer(),
              _buildStatusTag(),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(left: 10.w, right: 10.w, bottom: 17.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBaseInfo(),
                _buildPriceInfo(),
                _buildDescription(),
                _buildBottomStatus(),
              ],
            ),
          ),
        ],
      ),
    ).marginOnly(left: 16.w, right: 16.w, bottom: 10.w).onOpaqueTap(() {
      Get.toPrivateCustomDetail(privateId: model.privateId!);
    });
  }
}
