import 'dart:async';

import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/model/video_base_model.dart';

import '../../../components/easy_toast.dart';
import '../../../event_bus/event_bus.dart';
import '../../../http/service/api_service.dart';

class VideoResultPageController extends GetxController {
  VideoResultPageController(this.keyword);

  final pageSize = 2;

  final searchType = 1; // 视频

  String keyword;

  /// 长视频分页控制器
  final PagingController<int, VideoBaseModel> pagingController =
      PagingController(firstPageKey: 1);

  /// 长视频刷新控制器
  final EasyRefreshController refreshController = EasyRefreshController();
  final ScrollController scrollController = ScrollController();

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('写下你的评论…');

  StreamSubscription? subscription;

  @override
  void onInit() {
    loadData(1);
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
    pagingController.addPageRequestListener((pageKey) {
      loadData(pageKey);
    });
    subscription = EventBusInst.listen<SearchEvent>((event) {
      keyword = event.keyword;
      refreshController.callRefresh();
    });
  }

  @override
  onClose() {
    subscription?.cancel();
    commTextController.dispose();
    scrollController.dispose();
    refreshController.dispose();
    pagingController.dispose();
    super.onClose();
  }

  Future<void> loadData(int pageKey) async {
    try {
      debugPrint("longVideoPagingControllerListener: $pageKey");
      debugPrint("widget.keyWord: $keyword");

      final result = await httpInstance.get(
        url: 'search/keyWord',
        queryMap: {
          'searchWord': keyword,
          'searchType': searchType,
          'page': pageKey,
          'pageSize': pageSize
        },
        // complete: SearchVideoModel.fromJson,
      );
      List<dynamic> videoList = result["videoList"] ?? [];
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

  Future handleComment(int videoId) async {
    if (commTextController.text.isEmpty) {
      EasyToast.show('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: 'video/saveComment',
        body: {
          'parentId': 0,
          'topId': 0,
          'videoId': videoId,
          'content': commTextController.text
        },
      );
      EasyToast.show('评论成功');
      // ignore: empty_catches
    } catch (e) {}
    commTextController.text = '';
    focusNode.unfocus();
  }
}
