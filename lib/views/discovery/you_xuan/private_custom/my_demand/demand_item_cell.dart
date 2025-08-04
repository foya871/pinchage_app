import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/app_bg_view.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../../components/image_view.dart';
import '../../../../../components/text_view.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../routes/routes.dart';
import '../../../../../utils/app_utils.dart';
import '../../../../../utils/color.dart';
import '../../../../../model/discovery/private_custom_model.dart';
import '../../../../../utils/logger.dart';

class DemandItemCell extends StatefulWidget {
  const DemandItemCell(
      {super.key,
      required this.model,
      required this.mySplit,
      required this.onTap});

  final PrivateCustomModel model;
  final Function(bool, int) onTap;
  final int mySplit; //1-我的需求，2-我的接单

  @override
  State<DemandItemCell> createState() => _DemandItemCellState();
}

class _DemandItemCellState extends State<DemandItemCell> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 20.w),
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
          Padding(
            padding: EdgeInsets.only(bottom: 17.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBaseInfo(),
                _buildPriceInfo(),
                _buildDescription(),
                _buildBottomStatus(widget.model.status?.value ?? 0),
              ],
            ),
          ),
        ],
      ),
    ).marginOnly(bottom: 10.w);
  }

  /// 构建基本信息
  Widget _buildBaseInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: '${widget.model.province} > ${widget.model.city}',
          fontSize: 14.w,
          color: COLOR.color_333333,
          fontWeight: FontWeight.w600,
          overflow: TextOverflow.ellipsis,
        ).marginOnly(bottom: 5.w),
        Text(
          widget.model.title ?? '',
          style: TextStyle(
            fontSize: 13.w,
            color: COLOR.color_666666,
            fontWeight: FontWeight.w600,
          ),
        ).marginOnly(bottom: 5.w),
        TextView(
          text:
              '类型：${AppUtils.queryPrivateType(widget.model.privateType ?? 0)}',
          fontSize: 12.w,
          color: COLOR.color_666666,
        ).marginOnly(bottom: 5.w),
        TextView(
          text: '地址：${widget.model.address}',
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
          text: widget.model.consumption ?? '',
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
      '说明：${widget.model.instructions}',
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
  Widget _buildBottomStatus(int status) {
    if (status == 2) {
      //已完成
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 36.w,
            width: 228.w,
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
                      widget.mySplit == 1
                          ? '经纪人·${widget.model.nickName!}'
                          : widget.model.nickName!,
                      style: TextStyle(color: COLOR.white, fontSize: 13.w),
                    )
                  ],
                ),
              ],
            ),
          ),
          ImageView(
            src: AppImagePath.discovery_other_chat,
            width: 34.w,
            height: 34.w,
          ).onOpaqueTap(() {
            Get.toMessageDetail(conversationId: widget.model.userId ?? 0);
      
          }),
          AppBgView(
            backgroundColor: COLOR.color_C74E42,
            height: 36.w,
            width: 60.w,
            text: '已完成',
            textColor: COLOR.white,
            borderRadius: BorderRadius.circular(18.w),
          )
        ],
      );
    } else if (status == 0) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 36.w,
            width: 274.w + 60.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: COLOR.color_C74E42,
              borderRadius: BorderRadius.circular(18.w),
            ),
            child: Text(
              '待接单 剩余时间：${AppUtils.queryRemainingTime(widget.model.endTime ?? '')}',
              style: TextStyle(color: COLOR.white, fontSize: 13.w),
            ),
          ),
        ],
      );
    } else if (status == 1) {
      // 进行中
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 36.w,
            width: 160.w,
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
                      src: widget.model.logo ?? '',
                      width: 30.w,
                      height: 30.w,
                      borderRadius: BorderRadius.circular(15.w),
                      defaultPlace: AppImagePath.app_default_avatar,
                    ).marginRight(10.w),
                    SizedBox(
                      width: 100.w,
                      child: Text(
                        widget.mySplit == 1
                            ? '经纪人·${widget.model.nickName!}'
                            : widget.model.nickName!,
                        style: TextStyle(
                            color: COLOR.white,
                            fontSize: 13.w,
                            overflow: TextOverflow.ellipsis),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          ImageView(
            src: AppImagePath.discovery_other_chat,
            width: 34.w,
            height: 34.w,
          ).onOpaqueTap(() {
            Get.toMessageDetail(conversationId: widget.model.userId ?? 0);
          }),
          AppBgView(
            backgroundColor: COLOR.color_C74E42,
            height: 36.w,
            width: 60.w,
            text: '取消',
            textColor: COLOR.white,
            borderRadius: BorderRadius.circular(18.w),
          ).onOpaqueTap(() {
            widget.onTap.call(false, widget.model.privateId ?? 0);
          }),
          AppBgView(
            backgroundColor: COLOR.color_C74E42,
            height: 36.w,
            width: 60.w,
            text: '完成',
            textColor: COLOR.white,
            borderRadius: BorderRadius.circular(18.w),
          ).onOpaqueTap(() {
            widget.onTap.call(true, widget.model.privateId ?? 0);
          }),
        ],
      );
    } else {
      return const SizedBox.shrink();
    }
  }
}
