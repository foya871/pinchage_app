import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/http/api/api.dart';

import '../../../model/community/community_model.dart' show CommunityModel;
import '../../../model/community/meet_user_model.dart' show MeetUserModel;
import '../../../services/user_service.dart' show UserService;

class MyPublishPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();

  EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;
  int index = 0;
  List<(String, int)> tabs = [
    ('茶贴', 1),
    ('裸聊', 2),
    ('社区', 3),
  ];
  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndex = {
    1: 1,
    2: 1,
    3: 1,
  };

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this)
      ..addListener(() {
        if (tabController.indexIsChanging) {
          return;
        }
        getHttpData(isRefresh: true, tabIndex: tabController.index + 1);
      });
    super.onInit();
  }

  getHttpData({required bool isRefresh, required int tabIndex}) {
    Get.log("==========>tabIndex  ${tabIndex}");

    if (isRefresh) {
      pageIndex[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }

    if (tabIndex == 3) {
      Api.getMyPersonList(
              status: (index + 1),
              userId: "${userService.user.userId ?? 0}",
              sign: tabIndex,
              page: pageIndex[tabIndex]!)
          .then((response) {
        List<CommunityModel> model = (response ?? []).map((e) {
          return CommunityModel.fromJson(e.toJson());
        }).toList();
        pagingControllers[tabIndex]!
            .appendPage(model ?? [], pageIndex[tabIndex]!);
        pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
      });
      return;
    }

    Api.getMyIntegrates(type: 1, sign: tabIndex, page: pageIndex[tabIndex]!)
        .then((response) {
      Get.log("=========>model  ${response?.length}");

      if (response != null) {
        if (tabIndex == 1 || tabIndex == 2) {
          List<MeetUserModel> model = (response).map((e) {
            return MeetUserModel.fromJson(e.toMap());
          }).toList();
          pagingControllers[tabIndex]!.appendPage(model, pageIndex[tabIndex]!);
          pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        }
      } else if (tabIndex == 3) {
        List<CommunityModel> model = (response ?? []).map((e) {
          return CommunityModel.fromJson(e.toMap());
        }).toList();
        pagingControllers[tabIndex]!.appendPage(model, pageIndex[tabIndex]!);
        pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
      } else {
        pagingControllers[tabIndex]!.appendLastPage([]);
      }

      // if (tabIndex == 4) {
      //   if (response.comicsList != null && response.comicsList!.isNotEmpty) {
      //     pagingControllers[tabIndex]!
      //         .appendPage(response.comicsList ?? [], pageIndex[tabIndex]!);
      //     pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
      //   } else {
      //     pagingControllers[tabIndex]!.appendLastPage([]);
      //   }
      // }
      if (tabIndex == 5) {
        // if (response.pictureList != null &&
        //     response.pictureList!.isNotEmpty) {
        //   pagingControllers[tabIndex]!
        //       .appendPage(response.pictureList ?? [], pageIndex[tabIndex]!);
        //   pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        // } else {
        //   pagingControllers[tabIndex]!.appendLastPage([]);
        // }
      }
      if (tabIndex == 6) {
        // if (response.fictionList != null &&
        //     response.fictionList!.isNotEmpty) {
        //   pagingControllers[tabIndex]!
        //       .appendPage(response.fictionList ?? [], pageIndex[tabIndex]!);
        //   pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
        // } else {
        //   pagingControllers[tabIndex]!.appendLastPage([]);
        // }
      }
      // }
      // else {
      //   pagingControllers[tabIndex]!.appendLastPage([]);
      // }
    });
  }

  void setListIndex(List<String> list, int indexOf) {
    this.index = indexOf;
    getHttpData(isRefresh: true, tabIndex: tabController.index + 1);

    update();
  }
}
