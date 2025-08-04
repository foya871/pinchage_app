import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/video_base_model.dart';

import '../../../services/user_service.dart' show UserService;

enum MessageCollectType {
  video,
  teaFriend,
  personal,
  business,
  cityAgent,
  teaHouse,
}

class MessageCollectController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();

  EasyRefreshController refreshController = EasyRefreshController();
  late TabController tabController;
  int index = 0;
  List<(String, int)> tabs = [
    ('视频', 1),
    ('茶友分享', 2),
    ('个人发布', 3),
    ('商家发布', 4),
    ('城市代理', 5),
    ('茶坊裸聊', 6),
  ];
  final Map<int, PagingController<int, dynamic>> pagingControllers = {
    1: PagingController(firstPageKey: 1),
    2: PagingController(firstPageKey: 1),
    3: PagingController(firstPageKey: 1),
    4: PagingController(firstPageKey: 1),
    5: PagingController(firstPageKey: 1),
    6: PagingController(firstPageKey: 1),
  };
  Map<int, int> pageIndex = {
    1: 1,
    2: 1,
    3: 1,
    4: 1,
    5: 1,
    6: 1,
  };

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    // ..addListener(() {
    //   if (tabController.indexIsChanging) {
    //     return;
    //   }
    //   getHttpData(isRefresh: true, tabIndex: tabController.index + 1);
    // });
    super.onInit();
  }

  static const int _pageSize = 20;

  getHttpData({required bool isRefresh, required int tabIndex}) {
    if (isRefresh) {
      pageIndex[tabIndex] = 1;
      pagingControllers[tabIndex]!.refresh();
    }

    int page = pageIndex[tabIndex]!;

    if (tabIndex == 1) {
      Api.getUserFavoritesList(
        page: page,
        pageSize: _pageSize,
        userId: userService.user.userId ?? 0,
      ).then((response) {
        List<VideoBaseModel> model = (response ?? []).map((e) {
          return VideoBaseModel.fromJson(e.toJson());
        }).toList();

        final pagingController = pagingControllers[tabIndex]!;

        if (model.isNotEmpty) {
          int nextPage = page + 1;
          pagingController.appendPage(model, nextPage);
          pageIndex[tabIndex] = nextPage;

          // pagingControllers[tabIndex]!
          //     .appendPage(model ?? [], page);
          // pageIndex[tabIndex] = page + 1;
        } else {
          pagingController.appendLastPage([]);
        }
      });

      return;
    }

    Api.getMyLikeList(
            releaseUserType: tabIndex == 2
                ? 0
                : (tabIndex == 3 ? 2 : (tabIndex == 4 ? 1 : (tabIndex - 2))),
            userId: "${userService.user.userId ?? 0}",
            page: page,
            pageSize: _pageSize)
        .then((response) {
      final pagingController = pagingControllers[tabIndex]!;

      if (response?.isNotEmpty ?? false) {
        // int nextPage = pageIndex[tabIndex]! + 1;
        // pagingController.appendPage(response, nextPage);
        // pageIndex[tabIndex] = nextPage;
        int nextPage = page + 1;
        pagingController.appendPage(response ?? [], nextPage);
        pageIndex[tabIndex] = nextPage;
      } else {
        pagingController.appendLastPage([]);
      }
    });
    return;

    // Api.getMyIntegrates(type: 1, sign: tabIndex, page: pageIndex[tabIndex]!)
    //     .then((response) {
    //   Get.log("=========>model  ${response?.length}");
    //
    //   if (response != null) {
    //     if (tabIndex == 1 || tabIndex == 2) {
    //       List<MeetUserModel> model = (response).map((e) {
    //         return MeetUserModel.fromJson(e.toMap());
    //       }).toList();
    //       pagingControllers[tabIndex]!.appendPage(model, pageIndex[tabIndex]!);
    //       pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
    //     }
    //   } else if (tabIndex == 3) {
    //     List<CommunityModel> model = (response ?? []).map((e) {
    //       return CommunityModel.fromJson(e.toMap());
    //     }).toList();
    //     pagingControllers[tabIndex]!.appendPage(model, pageIndex[tabIndex]!);
    //     pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
    //   } else {
    //     pagingControllers[tabIndex]!.appendLastPage([]);
    //   }
    //
    //   // if (tabIndex == 4) {
    //   //   if (response.comicsList != null && response.comicsList!.isNotEmpty) {
    //   //     pagingControllers[tabIndex]!
    //   //         .appendPage(response.comicsList ?? [], pageIndex[tabIndex]!);
    //   //     pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
    //   //   } else {
    //   //     pagingControllers[tabIndex]!.appendLastPage([]);
    //   //   }
    //   // }
    //   if (tabIndex == 5) {
    //     // if (response.pictureList != null &&
    //     //     response.pictureList!.isNotEmpty) {
    //     //   pagingControllers[tabIndex]!
    //     //       .appendPage(response.pictureList ?? [], pageIndex[tabIndex]!);
    //     //   pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
    //     // } else {
    //     //   pagingControllers[tabIndex]!.appendLastPage([]);
    //     // }
    //   }
    //   if (tabIndex == 6) {
    //     // if (response.fictionList != null &&
    //     //     response.fictionList!.isNotEmpty) {
    //     //   pagingControllers[tabIndex]!
    //     //       .appendPage(response.fictionList ?? [], pageIndex[tabIndex]!);
    //     //   pageIndex[tabIndex] = pageIndex[tabIndex]! + 1;
    //     // } else {
    //     //   pagingControllers[tabIndex]!.appendLastPage([]);
    //     // }
    //   }
    //   // }
    //   // else {
    //   //   pagingControllers[tabIndex]!.appendLastPage([]);
    //   // }
    // });
  }

  void setListIndex(List<String> list, int indexOf) {
    index = indexOf;
    // getHttpData(isRefresh: true, tabIndex: tabController.index + 1);

    update();
  }
}
