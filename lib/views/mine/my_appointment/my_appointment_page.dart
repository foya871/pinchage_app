import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/no_more/no_data.dart';
import 'package:pinchage_app/components/no_more/no_more.dart';
import 'package:pinchage_app/components/text_view.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/model/discovery/filter_critera_model.dart';
import 'package:pinchage_app/model/discovery/private_custom_model.dart';
import 'package:pinchage_app/model/mine/reservation_record_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/color.dart';
import 'package:pinchage_app/utils/extension.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:pinchage_app/views/mine/my_appointment/my_appointment_controller.dart';
import 'package:pinchage_app/views/mine/my_appointment/views/appointment_input_remark_dialog.dart';
import 'package:pinchage_app/views/mine/my_appointment/views/appointment_select_date_dialog.dart';
import 'package:pinchage_app/views/mine/my_appointment/views/my_appointment_custom_item_view.dart';
import 'package:pinchage_app/views/mine/my_appointment/views/my_appointment_item_view.dart';
import 'package:pinchage_app/views/promotion/publish/views/publish_select_project_dialog.dart';

class MyAppointmentPage extends GetView<MyAppointmentController> {
  const MyAppointmentPage({super.key});

  Future<String?> _showSelectServiceDialog(
    String tradeNo,
    String? service,
  ) async {
    // final tags =
    //     service?.split(" ").map((e) => UserTags(tagName: e)).toList() ?? [];
    final List<UserTags>? result = await PublishSelectProjectDialog(
      options: controller.services,
    ).show();
    logger.i(result);
    final service = result?.map((e) => e.tagName).join(" ");
    final succeed = await controller.networkForBrokerRemarks(
      tradeNo: tradeNo,
      service: service,
    );
    return succeed ? service : null;
  }

  Future<String?> _showSelectDateDialog(
    String tradeNo,
    String? date,
  ) async {
    final result = await AppointmentSelectDateDialog(
      date == null ? null : DateTime.tryParse(date),
    ).show();
    logger.i(result);
    final selectedDate = result.toString();
    final succeed = await controller.networkForBrokerRemarks(
      tradeNo: tradeNo,
      date: selectedDate,
    );
    return succeed ? selectedDate : null;
  }

  Future<String?> _showInputRemarkDialog(
    String tradeNo,
    String? remark,
  ) async {
    final String? result = await AppointmentInputRemarkDialog(
      remark,
    ).show();
    logger.i(result);
    final succeed = await controller.networkForBrokerRemarks(
      tradeNo: tradeNo,
      remark: result,
    );
    return succeed ? result : null;
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const TextView(text: "我的预约"),
      bottom: PreferredSize(
        preferredSize: Size.zero,
        child: Divider(
          color: Colors.black.withValues(alpha: 0.15),
          height: 0.5.w,
        ),
      ),
    );
  }

  Widget _buildTypeTabbar() {
    return Obx(() {
      return TabBar(
        controller: controller.typeController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicatorPadding: EdgeInsets.zero,
        indicatorColor: Colors.transparent,
        overlayColor: WidgetStateProperty.all(COLOR.transparent),
        padding: EdgeInsets.zero,
        indicatorSize: TabBarIndicatorSize.tab,
        labelPadding: EdgeInsets.only(right: 10.w),
        tabs: controller.typeTabs.mapIndexed((index, e) {
          final isSelected = index == controller.typeIndex.value;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 86.w,
            height: 30.w,
            decoration: BoxDecoration(
              color: isSelected
                  ? COLOR.color_c74e42
                  : COLOR.color_999999.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(15.w),
            ),
            child: Center(
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: TextStyle(
                    color: isSelected ? COLOR.white : COLOR.color_666666,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500),
                child: Text(e.label),
              ),
            ),
          );
        }).toList(),
        // onTap: (i) {
        //   controller.loadData(type: i, status: 0, refresh: true);
        // },
      );
    });
  }

  Widget _buildStatusTabbar(TypeTab type, TabController tabController) {
    return Align(
      alignment: Alignment.centerLeft,
      child: TabBar(
        controller: tabController,
        labelStyle: TextStyle(
          color: COLOR.color_333333,
          fontSize: 14.w,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: TextStyle(
          color: COLOR.color_666666,
          fontSize: 14.w,
        ),
        indicatorColor: Colors.transparent,
        indicatorSize: TabBarIndicatorSize.label,
        tabAlignment: TabAlignment.start,
        isScrollable: true,
        labelPadding: EdgeInsets.only(right: 26.w),
        tabs: StatusTab.values.map((s) {
          return Tab(
            text: s.label,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildList(TypeTab type, StatusTab status) {
    final pagingController = controller.controllerFor(type, status);
    return EasyRefresh(
      onRefresh: () => pagingController.refresh(),
      child: PagedListView<int, dynamic>.separated(
        pagingController: pagingController,
        builderDelegate: PagedChildBuilderDelegate<dynamic>(
          itemBuilder: (_, item, __) {
            if (type == TypeTab.custom) {
              return _buildCustomItem(item as PrivateCustomModel);
            } else {
              return _buildRecordItem(item as ReservationRecordModel);
            }
          },
          noItemsFoundIndicatorBuilder: (_) => const NoData(),
          noMoreItemsIndicatorBuilder: (_) => const NoMore(),
        ),
        separatorBuilder: (BuildContext context, int index) {
          return 10.w.verticalSpaceFromWidth;
        },
      ),
    );
  }

  _showDialogForDoneCustom(PrivateCustomModel item) {
    showAlertDialog(
      Get.context!,
      title: "提示",
      message: '您确定完成交易订单吗？',
      leftText: '取消',
      rightText: "确定",
      backgroundImage: AppImagePath.app_default_dialog_bg,
      onRightButton: () async {
        final result = await controller.privateCancelOrDone(
          true,
          item.privateId ?? 0,
        );
        if (result) {
          item.status?.value = 2;
        }
      },
    );
  }

  _showDialogForCancelCustom(PrivateCustomModel item) {
    showAlertDialog(
      Get.context!,
      title: "提示",
      message: '当前订单未完成，取消订单后将退还用户预约金',
      leftText: '取消',
      rightText: "确定",
      backgroundImage: AppImagePath.app_default_dialog_bg,
      onRightButton: () async {
        final result = await controller.privateCancelOrDone(
          false,
          item.privateId ?? 0,
        );
        if (result) {
          item.status?.value = 3;
        }
      },
    );
  }

  Widget _buildCustomItem(PrivateCustomModel item) {
    return MyAppointmentCustomItemView(
      isBroker: controller.isBroker,
      model: item,
      doneAction: () async {
        _showDialogForDoneCustom(item);
      },
      cancelAction: () async {
        _showDialogForCancelCustom(item);
      },
      chatAction: () {
        Get.toMessageDetail(
          conversationId: item.userId ?? 0,
          meetingId: "${item.bgUserId ?? 0}",
        );
      },
    );
  }

  _showDialogForNoShow(ReservationRecordModel item) {
    showAlertDialog(
      Get.context!,
      title: "提示",
      message: '用户超时未进行后续交易，爽约将扣除用户预约金',
      leftText: '取消',
      rightText: "确定",
      backgroundImage: AppImagePath.app_default_dialog_bg,
      onRightButton: () async {
        final result = await controller.orderComplete(
          2,
          item.tradeNo ?? "",
        );
        if (result) {
          item.status?.value = 2;
        }
      },
    );
  }

  _showDialogForComplaint(ReservationRecordModel item) {
    showAlertDialog(
      Get.context!,
      title: "提示",
      message: '订单未完成之前不能申诉哦！',
      rightText: "知道了",
      isSingleButton: true,
      backgroundImage: AppImagePath.app_default_dialog_bg,
      onRightButton: () {},
    );
  }

  _showDialogForEvaluate(ReservationRecordModel item) {
    showAlertDialog(
      Get.context!,
      title: "提示",
      message: '优质评价通过审核可获得5金币奖励',
      leftText: '取消',
      rightText: "确定",
      backgroundImage: AppImagePath.app_default_dialog_bg,
      onRightButton: () async {
        Get.toMeetEvaluate(
          meetUserId: item.meetUserId ?? 0,
          tradeNo: item.tradeNo ?? '',
        );
      },
    );
  }

  _showDialogForOrderDone(ReservationRecordModel item) {
    showAlertDialog(
      Get.context!,
      title: "提示",
      message: '您确定完成交易订单吗？',
      leftText: '取消',
      rightText: "确定",
      backgroundImage: AppImagePath.app_default_dialog_bg,
      onRightButton: () async {
        final result = await controller.orderComplete(
          1,
          item.tradeNo ?? "",
        );
        if (result) {
          item.status?.value = 1;
        }
      },
    );
  }

  _showDialogForCancelOrder(ReservationRecordModel item) {
    showAlertDialog(
      Get.context!,
      title: "提示",
      message: '当前订单未完成，取消订单后将退还用户预约金',
      leftText: '取消',
      rightText: "确定",
      backgroundImage: AppImagePath.app_default_dialog_bg,
      onRightButton: () async {
        final result = await controller.orderComplete(
          3,
          item.tradeNo ?? "",
        );
        if (result) {
          item.status?.value = 3;
        }
      },
    );
  }

  Widget _buildRecordItem(ReservationRecordModel item) {
    return MyAppointmentItemView(
      isBroker: controller.isBroker,
      model: item,
      selectDateAction: () async {
        final date = await _showSelectDateDialog(
          item.tradeNo ?? "",
          item.appointmentTime?.value,
        );
        if (date != null) {
          item.appointmentTime?.value = date;
        }
      },
      selectServiceAction: () async {
        final result = await _showSelectServiceDialog(
          item.tradeNo ?? "",
          item.serviceType?.value,
        );
        if (result != null) {
          item.serviceType?.value = result;
        }
      },
      inputMarkAction: () async {
        final remark = await _showInputRemarkDialog(
          item.tradeNo ?? "",
          item.orderRemarkInfo?.value,
        );
        if (remark != null) {
          item.orderRemarkInfo?.value = remark;
        }
      },
      cancelAction: () async {
        _showDialogForCancelOrder(item);
      },
      noShowAction: () async {
        _showDialogForNoShow(item);
      },
      doneAction: () async {
        _showDialogForOrderDone(item);
      },
      chatAction: () async {
        Get.toMessageDetail(
          conversationId: item.releaseUserId ?? 0,
          meetingId: "${item.meetUserId ?? 0}",
        );
      },
      evaluateAction: () async {
        _showDialogForEvaluate(item);
      },
      complaintAction: () async {
        if (item.status?.value == 0) {
          _showDialogForComplaint(item);
        } else {
          Get.toMeetComplaint(
            meetUserId: item.meetUserId ?? 0,
            type: 2,
            tradeNo: item.tradeNo ?? '',
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          14.w.verticalSpaceFromWidth,
          // 一级 Tab
          _buildTypeTabbar(),
          // 内容
          Expanded(
            child: TabBarView(
              controller: controller.typeController,
              children: controller.typeTabs.map((type) {
                final statusController = controller.statusControllers[type]!;
                return Column(
                  children: [
                    // 二级 Tab
                    _buildStatusTabbar(type, statusController),
                    // 列表
                    Expanded(
                      child: TabBarView(
                        controller: statusController,
                        children: StatusTab.values.map((status) {
                          return _buildList(type, status); // 每个状态对应独立列表
                        }).toList(),
                      ),
                    )
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ).paddingHorizontal(16.w),
    );
  }
}
