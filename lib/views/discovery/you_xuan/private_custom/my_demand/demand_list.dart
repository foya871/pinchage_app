import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:get/get.dart';
import '../../../../../components/diolog/dialog.dart';
import '../../../../../components/easy_toast.dart';
import '../../../../../components/no_more/no_data.dart';
import '../../../../../components/no_more/no_more.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../http/api/api.dart';
import '../../../../../model/discovery/private_custom_model.dart';
import '../../../../../utils/color.dart';
import 'demand_item_cell.dart';

// tk CommunityList Page
class DemandListPage extends StatefulWidget {
  const DemandListPage(
      {super.key, required this.status, required this.mySplit});

  final int status; //1-进行中 2-已完成
  final int mySplit; //1-我的需求，2-我的接单

  @override
  State<DemandListPage> createState() => _DemandListPageState();
}

class _DemandListPageState extends State<DemandListPage> {
  final _pageSize = 20;
  final PagingController<int, PrivateCustomModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  void _initListData(int pageKey) {
    Api.getPrivateMyOrderList(
            page: pageKey,
            pageSize: _pageSize,
            mySplit: widget.mySplit,
            status: widget.status)
        .then((value) {
      if (value.length < _pageSize) {
        _pagingController.appendLastPage(value);
      } else {
        _pagingController.appendPage(value, pageKey + 1);
      }
    });
  }

  void _cancelOrDone(bool choose, int privateId) {
    if (widget.mySplit == 1) {
      //我的需求 -进行中
      if (choose == false) {
        showAlertDialog(
          Get.context!,
          title: "提示",
          message: '该需求已被商家接单，取消该需求将\n不会退还预约金',
          leftText: '取消',
          rightText: "确定",
          backgroundImage: AppImagePath.app_default_dialog_bg,
          onRightButton: () {
            Api.privateCancelOrDone(privateId: privateId, choose: choose)
                .then((value) {
              if (value) {
                _pagingController.refresh();
              } else {
                EasyToast.show('操作失败');
              }
            });
          },
        );
      } else {
        //我的需求 -已完成
        showAlertDialog(
          Get.context!,
          title: "提示",
          message: '是否确定要完成该发布需求',
          backgroundImage: AppImagePath.app_default_dialog_bg,
          onRightButton: () {
            Api.privateCancelOrDone(privateId: privateId, choose: choose)
                .then((value) {
              if (value) {
                _pagingController.refresh();
              } else {
                EasyToast.show('操作失败');
              }
            });
          },
        );
      }
    } else {
      //我的接单
      if (choose == false) {
        //取消
        showAlertDialog(
          Get.context!,
          title: "提示",
          message: '当前订单未完成，取消订单后\n将退还用户预约金',
          backgroundImage: AppImagePath.app_default_dialog_bg,
          onRightButton: () {
            Api.privateCancelOrDone(privateId: privateId, choose: choose)
                .then((value) {
              if (value) {
                _pagingController.refresh();
              } else {
                EasyToast.show('操作失败');
              }
            });
          },
        );
      } else {
        //完成
        showAlertDialog(
          Get.context!,
          title: "提示",
          message: '只有当用户提交完成订单后，或超过剩余\n服务时间才能点击完成订单',
          isSingleButton: true,
          rightText: "知道了",
          backgroundImage: AppImagePath.app_default_dialog_bg,
          onRightButton: () {
            Api.privateCancelOrDone(privateId: privateId, choose: choose)
                .then((value) {
              if (value) {
                _pagingController.refresh();
              } else {
                EasyToast.show('操作失败');
              }
            });
          },
        );
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
    _pagingController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        _pagingController.refresh();
      },
      child: PagedListView<int, PrivateCustomModel>(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<PrivateCustomModel>(
          noMoreItemsIndicatorBuilder: (context) => const NoMore(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) {
            return DemandItemCell(
                model: item,
                mySplit: widget.mySplit,
                onTap: (bool choose, int privateId) {
                  _cancelOrDone(choose, privateId);
                });
          },
        ),
      ),
    );
  }
}
