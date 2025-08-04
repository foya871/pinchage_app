import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/model/video_base_model.dart';
import 'package:pinchage_app/views/discovery/flowers_record/record_of_flowers_page_controller.dart';

import '../../../event_bus/event_bus.dart';
import '../../../http/service/api_service.dart';

class VideoListPageController extends GetxController {
  VideoListPageController(this.classifyId);

  final pageSize = 20;

  int classifyId;
  int sortType = -1;

  /// 长视频分页控制器
  final PagingController<int, VideoBaseModel> pagingController =
      PagingController(firstPageKey: 1);

  /// 长视频刷新控制器
  final EasyRefreshController refreshController = EasyRefreshController();
  final ScrollController scrollController = ScrollController();

  StreamSubscription? subscription;

  @override
  void onInit() {
    // loadData(1);
    var sortStr = Get.find<RecordOfFlowersPageController>().sortStr;
    sortType = sortStr == '最热'
        ? 2
        : sortStr == '最新'
            ? 1
            : -1;
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      loadData(pageKey);
    });
    subscription = EventBusInst.listen<VideoFilterEvent>((event) {
      sortType = event.sortType;
      refreshController.callRefresh();
    });
  }

  @override
  onClose() {
    scrollController.dispose();
    refreshController.dispose();
    pagingController.dispose();
    super.onClose();
  }

  Future<void> loadData(int pageKey) async {
    try {
      debugPrint("widget.classifyId: $classifyId");
      Map<String, dynamic> query;
      if (classifyId == 0) {
        query = {'sortType': sortType, 'page': pageKey, 'pageSize': pageSize};
      } else {
        query = {
          'classifyId': classifyId,
          'sortType': sortType,
          'page': pageKey,
          'pageSize': pageSize
        };
      }
      final result = await httpInstance.get(
        url: 'video/getVideoByClassifyId',
        queryMap: query,
        // complete: SearchVideoModel.fromJson,
      );
      List<dynamic> videoList = result["data"] ?? [];
      List<VideoBaseModel> data =
          videoList.map((e) => VideoBaseModel.fromJson(e)).toList();
      if (pageKey == 1) {
        pagingController.itemList?.clear();
      }
      if (data.isNotEmpty && data.length == pageSize) {
        // final ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.VIDEO_LIST_INSERT);
        //
        // List<dynamic> combined =
        //     _insertAds(data, pageKey, interval: ads.isEmpty ? 0 : longVideoAdInterval);
        pagingController.appendPage(data, pageKey + 1);
      } else {
        pagingController.appendLastPage(data);
      }
    } catch (e) {
      pagingController.error = e;
    }
  }

  List<dynamic> _insertAds<T>(List<T> items, int pageKey, {int interval = 0}) {
    if (interval == 0) {
      return items;
    }
    List<dynamic> combined = [];
    int offset = pageKey * 10; // 假设每页固定数量
    for (int i = 0; i < items.length; i++) {
      combined.add(items[i]);
      int globalIndex = offset + i;
      if ((globalIndex + 1) % interval == 0) {
        // 每5个普通项后插入广告
        combined.add(null);
      }
    }
    return combined;
  }
}
