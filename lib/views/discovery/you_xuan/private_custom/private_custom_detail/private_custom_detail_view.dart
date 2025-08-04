import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/extension.dart';

import '../../../../../components/text_view.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../utils/app_utils.dart';
import '../../../../../utils/color.dart';
import '../../../../../utils/utils.dart';
import 'private_custom_detail_controller.dart';

class PrivateCustomDetailPage extends StatelessWidget {
  PrivateCustomDetailPage({super.key});

  final PrivateCustomDetailController controller =
      Get.put(PrivateCustomDetailController());

  /// 构建基本信息
  Widget _buildBaseInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text:
              '${controller.privateCustomDetail!.province!}>${controller.privateCustomDetail!.city!}',
          fontSize: 14.w,
          color: COLOR.color_333333,
          fontWeight: FontWeight.w600,
          overflow: TextOverflow.ellipsis,
        ).marginOnly(bottom: 5.w),
        Text(
          controller.privateCustomDetail!.title!,
          style: TextStyle(
            fontSize: 13.w,
            color: COLOR.color_666666,
            fontWeight: FontWeight.w600,
          ),
        ).marginOnly(bottom: 5.w),
        TextView(
          text:
              '类型：${AppUtils.queryPrivateType(controller.privateCustomDetail!.privateType!)}',
          fontSize: 12.w,
          color: COLOR.color_666666,
        ).marginOnly(bottom: 5.w),
        TextView(
          text: '地址：${controller.privateCustomDetail!.address!}',
          fontSize: 12.w,
          color: COLOR.color_666666,
        ).marginOnly(bottom: 5.w),
        _buildPriceInfo(),
        Text(
          '说明：${controller.privateCustomDetail!.instructions!}',
          maxLines: 2,
          style: TextStyle(
            fontSize: 12.w,
            color: COLOR.color_666666,
            overflow: TextOverflow.ellipsis,
            fontWeight: FontWeight.w500,
          ),
        )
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
          text: controller.privateCustomDetail!.consumption!,
          fontSize: 12.w,
          fontWeight: FontWeight.w500,
          color: COLOR.color_E0A75D,
        )
      ],
    ).marginBottom(5.w);
  }

  Widget _buildBottomBtn(int status) {
    String text = '';
    bool isSelf = controller.privateCustomDetail!.userId! ==
        Get.find<UserService>().user.userId!;
    bool canClick = false;
    if (status == 0) {
      if (isSelf) {
        text = '待接单';
      } else {
        text = '立即抢单';
        canClick = true;
      }
    } else if (status == 1) {
      if (isSelf) {
        text = '已接单';
      } else {
        text = '进行中';
      }
    } else if (status == 2) {
      text = '已完成';
    } else {
      return const SizedBox.shrink();
    }
    return Container(
      height: 44.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: canClick
            ? COLOR.color_c74e42
            : COLOR.color_c74e42.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(22.w),
      ),
      child: TextView(
        text: text,
        fontSize: 15.w,
        color: canClick ? COLOR.white : COLOR.white.withValues(alpha: 0.8),
        fontWeight: FontWeight.w600,
      ),
    ).marginOnly(bottom: 20.w).onOpaqueTap(() {
      if (canClick) {
        controller.grabOrder();
      }
    });
  }

  /// 构建底部状态
  Widget _buildBottomStatus() {
    int userId = controller.privateCustomDetail!.userId!;
    int currentUserId = Get.find<UserService>().user.userId!;
    bool isSelf = userId == currentUserId;
    return Container(
      color: COLOR.color_F6F2EF,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 13.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextView(
                text: '已缴预约金：',
                fontSize: 12.w,
                color: COLOR.color_666666,
              ),
              TextView(
                text: '${controller.privateCustomDetail!.price!}',
                fontSize: 12.w,
                color: COLOR.color_E0A75D,
                fontWeight: FontWeight.w500,
              )
            ],
          ).marginBottom(4.w),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextView(
                text: '联系方式：',
                fontSize: 12.w,
                color: COLOR.color_666666,
              ),
              TextView(
                text: controller.privateCustomDetail!.information!,
                fontSize: 12.w,
                color: COLOR.color_c74e42,
                fontWeight: FontWeight.w500,
              )
            ],
          ).marginBottom(4.w),
          _buildBrokerInfo(controller.privateCustomDetail!.status!.value),
        ],
      ),
    ).marginBottom(20.w);
  }

  /// 构建接单人信息
  Widget _buildBrokerInfo(int status) {
    if (status == 0) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          TextView(
            text: '剩余时间：',
            fontSize: 12.w,
            color: COLOR.color_666666,
          ),
          TextView(
              text: AppUtils.queryRemainingTime(
                  controller.privateCustomDetail!.endTime!),
              fontSize: 12.w,
              color: COLOR.color_666666,
              fontWeight: FontWeight.w500)
        ],
      );
    } else if (status == 1) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          TextView(
            text: '接单人：经纪人-',
            fontSize: 12.w,
            color: COLOR.color_666666,
          ),
          TextView(
              text: controller.privateCustomDetail!.brokerName!,
              fontSize: 12.w,
              color: COLOR.color_666666,
              fontWeight: FontWeight.w500)
        ],
      );
    } else if (status == 2) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              TextView(
                text: '完成时间：',
                fontSize: 12.w,
                color: COLOR.color_666666,
              ),
              TextView(
                  text: Utils.dateFmt(controller.privateCustomDetail!.endAt!),
                  fontSize: 12.w,
                  color: COLOR.color_666666,
                  fontWeight: FontWeight.w500)
            ],
          ).marginBottom(4.w),
          TextView(
            text: '接单人：经纪人-${controller.privateCustomDetail!.brokerName!}',
            fontSize: 12.w,
            color: COLOR.color_666666,
          ),
        ],
      );
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('意向详情'),
        elevation: 3.w,
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1.w),
          child: Container(
            height: 1.w,
            color: COLOR.color_F0F0F0,
          ),
        ),
      ),
      body: GetBuilder<PrivateCustomDetailController>(
        builder: (controller) {
          return controller.privateCustomDetail == null
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding:
                        EdgeInsets.only(left: 16.w, right: 16.w, top: 10.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10.w, vertical: 20.w),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.w),
                            image: const DecorationImage(
                              image: AssetImage(
                                  AppImagePath.discovery_pravitecustom_bg),
                              fit: BoxFit.fill,
                            ),
                            border: Border.all(
                              color: COLOR.color_F3EEEA,
                              width: 1.w,
                            ),
                          ),
                          child: _buildBaseInfo(),
                        ).marginOnly(bottom: 8.w),
                        _buildBottomStatus(),
                        _buildBottomBtn(
                            controller.privateCustomDetail!.status!.value),
                        TextView(
                                text: '玩法规则',
                                fontSize: 16.w,
                                color: COLOR.color_333333,
                                fontWeight: FontWeight.w600)
                            .marginBottom(10.w),
                        Text(
                          '1:意向单为用户提供便捷服务功能，分为需求方和接单方，通过认证的美女和认证的经济人可以接受订单\n2:需求方已交的预约金算到服务总金额里面，用户完成服务后，平台上点击“完成服务”，结算剩余金额即可\n3:屡次爽约却情况恶劣的需求方，平台将取消该用户的意向功能\n4:接单方禁止私下收取需求方定金/路费等，若收取请沟通协商好\n5:接单方若要求需求方违规操作平台意向流程，需求方可反馈平台，经查属实将会奖励等额预约金\n6:接单方若未能按需求方提供需求服务，一方点击取消意向合作便可重新接单或重新寻找接单对象',
                          style: TextStyle(
                            fontSize: 13.w,
                            color: COLOR.color_666666,
                            height: 23 / 13,
                          ),
                        ).marginBottom(kBottomNavigationBarHeight),
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}
