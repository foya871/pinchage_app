import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/discovery/filter_critera_model.dart';
import 'package:pinchage_app/services/user_service.dart';

class MyAppointmentController extends GetxController
    with GetTickerProviderStateMixin {
  static const int _pageSize = 30;

  late final List<TypeTab> typeTabs;
  late final TabController typeController;
  final typeIndex = 0.obs;

  late final Map<TypeTab, TabController> statusControllers;

  bool get isBroker => Get.find<UserService>().user.broker! > 0;

  /// PagingController 集合：TypeTab -> StatusTab -> PagingController
  final Map<TypeTab, Map<StatusTab, PagingController<int, dynamic>>>
      pagingControllers = {};

  final services = <UserTags>[].obs;

  @override
  void onInit() {
    super.onInit();
    typeTabs = isBroker
        ? [TypeTab.merchantRelease, TypeTab.custom]
        : [TypeTab.personalRelease, TypeTab.teahouseChat, TypeTab.custom];

    typeController = TabController(length: typeTabs.length, vsync: this);
    typeController.addListener(() {
      typeIndex.value = typeController.index;
    });
    statusControllers = {
      for (var element in typeTabs)
        element: TabController(length: 2, vsync: this)
          ..addListener(() {
            final type = element;
            final statusIndex = statusControllers[type]!.index;
            final status =
                statusIndex == 0 ? StatusTab.ongoing : StatusTab.completed;

            final pagingController = controllerFor(type, status);

            if (pagingController.itemList == null ||
                pagingController.itemList!.isEmpty) {
              pagingController.refresh();
            }
          })
    };

    for (var type in typeTabs) {
      final statusMap = <StatusTab, PagingController<int, dynamic>>{};
      for (var status in StatusTab.values) {
        final controller = PagingController<int, dynamic>(firstPageKey: 1)
          ..addPageRequestListener((pageKey) {
            _fetchPage(type, status, pageKey);
          });
        statusMap[status] = controller;
      }
      pagingControllers[type] = statusMap;
    }

    fetchReleaseCriteria();
  }

  PagingController<int, T> controllerFor<T>(TypeTab type, StatusTab status) {
    return pagingControllers[type]![status]! as PagingController<int, T>;
  }

  Future<void> _fetchPage(
    TypeTab type,
    StatusTab status,
    int pageKey,
  ) async {
    final pc = pagingControllers[type]![status]!;
    try {
      final List items;
      if (type == TypeTab.custom) {
        final mySplit = isBroker ? 2 : 1;
        items = await Api.getPrivateMyOrderList(
          page: pageKey,
          pageSize: _pageSize,
          mySplit: mySplit,
          status: status.apiValue + 1,
        );
      } else {
        items = await Api.getReservationRecordList(
              page: pageKey,
              pageSize: _pageSize,
              self: true,
              status: status.apiValue,
              type: type.apiValue,
            ) ??
            [];
      }

      final isLastPage = items.length < _pageSize;
      if (isLastPage) {
        pc.appendLastPage(items);
      } else {
        pc.appendPage(items, pageKey + 1);
      }
    } catch (error) {
      pc.error = error;
    }
  }

  fetchReleaseCriteria() async {
    final resp = await Api.getReleaseCriteria();
    if (resp?.server != null) {
      services.value = resp!.server ?? [];
    }
  }

  Future<bool> networkForBrokerRemarks({
    String? date,
    String? service,
    String? remark,
    required String tradeNo,
  }) async {
    return Api.brokerRemarks(
      tradeNo: tradeNo,
      appointmentTime: date,
      serviceType: service,
      orderRemarkInfo: remark,
    );
  }

  //私人定制  false-取消 true-完成
  Future<bool> privateCancelOrDone(bool choose, int privateId) async {
    final result = await Api.privateCancelOrDone(
      choose: choose,
      privateId: privateId,
    );
    return result;
  }

// 订单操作：1-完成 2-爽约 3-取消订单
  Future<bool> orderComplete(int status, String tradeNo) async {
    final result = await Api.orderComplete(
      status: status,
      tradeNo: tradeNo,
    );
    return result;
  }

  @override
  void onClose() {
    for (var statusMap in pagingControllers.values) {
      for (var pc in statusMap.values) {
        pc.dispose();
      }
    }
    super.onClose();
  }
}

/// 一级 Tab 类型
enum TypeTab { personalRelease, merchantRelease, teahouseChat, custom }

extension TypeTabExt on TypeTab {
  String get label {
    switch (this) {
      case TypeTab.personalRelease:
        return '个人预约';
      case TypeTab.merchantRelease:
        return '商家发布';
      case TypeTab.teahouseChat:
        return '茶坊裸聊';
      case TypeTab.custom:
        return '私人定制';
    }
  }

  int get apiValue {
    switch (this) {
      case TypeTab.personalRelease:
        return 1;
      case TypeTab.teahouseChat:
        return 2;
      default:
        return 0;
    }
  }
}

/// 二级 Tab 类型
enum StatusTab { ongoing, completed }

extension StatusTabExt on StatusTab {
  String get label => this == StatusTab.ongoing ? '进行中' : '已完成';
  int get apiValue => this == StatusTab.ongoing ? 0 : 1;
}
