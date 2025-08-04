part of 'api.dart';

// ignore: library_private_types_in_public_api
extension ApiVideo on _Api {
  // 获取标签
  Future<List<TagsModel>?> fetchVideoHotTagsByClassify(int classifyId) =>
      fetchVideoTagsByClassify(classifyId: classifyId, mark: 2);
  Future<List<TagsModel>?> fetchVideoTagsByClassify(
      {required int classifyId, int? mark}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tags/getTags',
        queryMap: {'classifyId': classifyId, 'mark': mark},
        complete: TagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 榜单视频
  Future<List<VideoBaseModel>?> fetchVideoRankByClassify({
    required int classifyId,
    required int page,
    required int pageSize,
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/getRankVideos',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
          'type': type,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 查询网黄
  Future<PornographyListResp?> fetchPornography({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'content/getPornographyList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: PornographyListResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 短视频-关注
  Future<List<VideoBaseModel>?> fetchShortVideoFocusList({
    required int page,
    required int pageSize,
  }) =>
      _fetchShortVideo(
        page: page,
        pageSize: pageSize,
        recommend: false,
      );

  // 短视频-推荐
  Future<List<VideoBaseModel>?> fetchShortVideoRecommend({
    required int page,
    required int pageSize,
    bool? refresh,
  }) =>
      _fetchShortVideo(
          page: page, pageSize: pageSize, recommend: true, refresh: refresh);

  // 短视频
  Future<List<VideoBaseModel>?> _fetchShortVideo({
    required int page,
    required int pageSize,
    bool? recommend,
    bool? refresh,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/queryBrushVideos',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          //排序：1-关注 2-推荐
          'sortType': recommend == true ? 2 : 1,
          "refresh": refresh,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> fetchVideoHouse({
    required int page,
    required int pageSize,
    int? sortMark,
    int? videoType,
    String? tagsTitle,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryVideoHouse',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortMark': sortMark,
          'videoType': videoType,
          'tagsTitle': tagsTitle,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///查询分类视频
  Future<List<VideoBaseModel>?> fetchVideoByClassify({
    required String classifyTitle,
    required int page,
    required int pageSize,

    ///1-最新 2-本周最热 3-最多观看 4-推荐
    int? sortType,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryVideoByClassify',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyTitle': classifyTitle,
          'sortType': sortType,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///筛选条件查询视频
  Future<List<VideoBaseModel>?> fetchVideoByCondition({
    required int page,
    required int pageSize,
    required int classifyId,
    int? sortType,
    List<int>? tagsId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/getByClassify',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'classifyId': classifyId,
          'sortType': sortType,
          'tagsId': tagsId,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<AttentionUserVideosResp?> fetchAttentionUserVideo({
    required int page,
    required int pageSize,
    VideoSortType? sortType,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/attentionUserVideo',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: AttentionUserVideosResp.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  // 标签列表
  Future<List<TagsModel>?> fetchTagsList({int? parentId}) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/tagsList',
        queryMap: {
          'parentId': parentId,
        },
        complete: TagsModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 我的分类列表
  Future<List<ClassifyModel>?> fetchMyClassifyList() async {
    try {
      final resp = await httpInstance.get(
        url: 'video/userClassifyList',
      );

      if (resp != null &&
          resp is Map &&
          resp["data"] != null &&
          resp["data"] is List) {
        List<String> arr = List<String>.from(resp["data"]);
        final items = arr
            .map((e) => ClassifyModel.fromJson({"classifyTitle": e}))
            .toList();
        return items;
      }
    } catch (e) {
      return null;
    }
  }

  ///所有分类
  Future<List<ClassifyModel>?> fetchAllClassifyList({
    ///1-全部热门分类 2-首页导航栏
    required int sign,

    ///分类类型：1-首页 2-暗网
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'video/classifyList',
        queryMap: {
          "sign": sign,
          "type": type,
        },
      );
      if (resp != null &&
          resp is Map &&
          resp["data"] != null &&
          resp["data"] is List) {
        List<String> arr = List<String>.from(resp["data"]);
        final items = arr
            .map((e) => ClassifyModel.fromJson({"classifyTitle": e}))
            .toList();
        return items;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // Future<List<CheckinGiftList>?> getDailyCircles() async {
  //   try {
  //     final resp = await httpInstance.get(
  //       url: 'dailyFitUser/circles',
  //       queryMap: {},
  //       complete: CheckinGiftList.fromJson,
  //     );
  //     return resp ?? [];
  //   } catch (e) {
  //     return null;
  //   }
  // }

  Future<DailyFitUserCircles?> getBaseUserReward() async {
    try {
      final resp = await httpInstance.post(
        url: 'dailyFitUser/base/UserReward',
        complete: DailyFitUserCircles.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///保存分类
  Future<bool> saveCustomClassify(List<ClassifyModel> list) async {
    try {
      final resp = await httpInstance.post(
        url: 'video/add/customizeClassify',
        body: {
          "classifyTitles": list.map((e) => e.classifyTitle).toList(),
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }
}
