import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../http/api/api.dart';
import '../../../model/community/meet_user_model.dart';
import '../../../utils/logger.dart';

class VideoAuthenticationController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late final TabController tabController;
  final PagingController<int, MeetUserModel> pagingController =
      PagingController<int, MeetUserModel>(firstPageKey: 1);
  RxInt menuIndex = 0.obs;
  RxList<MeetUserModel> topUserList = <MeetUserModel>[].obs;

  List<String> menuList = [
    '最新发布',
    '最多预约',
    '最多收藏',
    '随机排序',
    '价格最低',
    '价格最高',
    '评价最高'
  ];

  @override
  void onInit() {
    tabController = TabController(length: menuList.length, vsync: this);
    queryTopUserList();
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    pagingController.dispose();
    super.onClose();
  }

  queryTopUserList() {
    Api.fetchMeetUserList(
      page: 1,
      pageSize: 3,
      sortType: 0,
      videoCert: true,
      releaseUserType: 1,
    ).then((value) {
      topUserList.value = value;
    });
  }

  queryUserMeetList(int page) {
    Api.fetchMeetUserList(
      page: page,
      sortType: menuIndex.value,
      releaseUserType: 1,
      videoCert: true,
    ).then((value) {
      if (value.length < 20) {
        pagingController.appendLastPage(value);
      } else {
        pagingController.appendPage(value, page + 1);
      }
    });
  }
}
