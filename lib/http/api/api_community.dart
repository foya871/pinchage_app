part of 'api.dart';

extension ApiCommunity on _Api {
  ///获取社区列表
  ///[type] 1-精选 2-最新 3-最热
  Future<List<CommunityModel>> getCommunityDynamicLists({
    required String id,
    required int page,
    int pageSize = 20,
    int type = 1,
  }) async {
    Map<String, dynamic> request = {
      'page': page,
      'pageSize': pageSize,
      'type': type
    };
    if (id.isNotEmpty) {
      if (id != '00000') {
        request['id'] = id;
      }
    }
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/list',
        queryMap: request,
        complete: CommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取动态详情
  Future<CommunityModel?> getCommunityDynamicDetails({
    required int dynamicId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/dynamicInfo',
        queryMap: {'dynamicId': dynamicId},
        complete: CommunityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///点赞或者取消点赞
  likeOrCancelLike({required bool isLike, required int dynamicId}) async {
    try {
      await httpInstance.post(
        url: isLike ? 'community/dynamic/like' : 'community/dynamic/unLike',
        body: {'dynamicId': dynamicId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///评论列表
  Future<List<CommentModel>> getCommunityCommentList({
    required int dynamicId,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/commentList',
        queryMap: {
          'dynamicId': dynamicId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommentModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///发送评论
  Future<bool> sendCommunityComment({
    required int dynamicId,
    required String content,
    required int topId,
    int? parentId,
  }) async {
    try {
      final response = await httpInstance.post(
          url: 'community/dynamic/saveComment',
          body: {
            'dynamicId': dynamicId,
            "content": content,
            "topId": topId,
            if (parentId != null) 'parentId': parentId,
          },
          complete: CommentModel.fromJson);
      return true;
    } catch (e) {
      return false;
    }
  }

  // 评论点赞
  Future<bool> dynamicCommentLike(int commentId) async {
    try {
      await httpInstance.post(url: 'community/dynamic/comment/saveLike', body: {
        'commentId': commentId,
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  // 取消评论点赞
  Future<bool> dynamicCommentUnLike(int commentId) async {
    try {
      await httpInstance.post(
        url: 'community/dynamic/comment/unLike',
        body: {'commentId': commentId},
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // toogle 点赞
  Future<bool> toogleDynamicCommentLike(int commentId, {required bool? like}) {
    if (like == true) {
      return dynamicCommentUnLike(commentId);
    } else {
      return dynamicCommentLike(commentId);
    }
  }

  ///获取圈子列表
  Future<dynamic> getPublishTags() async {
    try {
      final response = await httpInstance.get(
        url: '/coterie/list',
        queryMap: {'isAll': true},
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///发布帖子
  Future<bool> publishRelease(Map<String, dynamic>? body) async {
    try {
      await httpInstance.post(
        url: '/community/dynamic/release',
        body: body,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //////////////////////////////////////////////////////////////////////////////////////
  Future<List<TopicModel>?> getCommunityClassify() async {
    try {
      final response = await httpInstance.get(
        url: 'topic/classifyList',
        complete: TopicModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<CommunityTopicModel>?> getHotTopic({
    required String classify,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'classifyName': classify,
          'hot': true,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getDynamicList({
    required int loadType,
    required String classify,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'loadType': loadType,
          'classifyName': classify,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getRecommendDynamicList({
    required int loadType,
    int? regularClassifyType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'loadType': loadType,
          'regularClassifyType': regularClassifyType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getTopicDynamicList({
    required int loadType,
    required String topic,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'loadType': loadType,
          'topic': topic,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getPersonDynamicList({
    required int userId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/person/list',
        queryMap: {
          'userId': userId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> communityPraise({
    required int dynamicId,
    required bool isLike,
  }) async {
    try {
      String apiUrl = '';
      if (isLike == true) {
        apiUrl = 'community/dynamic/unLike';
      } else {
        apiUrl = 'community/dynamic/like';
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> bloggerAttention({
    required int toUserId,
    required bool isAttention,
  }) async {
    try {
      String apiUrl = '';
      if (isAttention == true) {
        apiUrl = 'user/attention/cancel';
      } else {
        apiUrl = 'user/attention';
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'toUserId': toUserId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityAttention({
    required int toUserId,
    required bool isAttention,
  }) async {
    try {
      String apiUrl = '';
      if (isAttention == true) {
        apiUrl = 'user/attention/cancel';
      } else {
        apiUrl = 'user/attention';
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'toUserId': toUserId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityFavorite({
    required int dynamicId,
    required bool isFavorite,
  }) async {
    try {
      String apiUrl = '';
      if (isFavorite == true) {
        apiUrl = 'community/dynamic/unFavorite';
      } else {
        apiUrl = 'community/dynamic/favorite';
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> commentPraise({
    required int commentId,
    required bool isLike,
  }) async {
    try {
      String apiUrl = '';
      if (isLike == true) {
        apiUrl = 'community/dynamic/comment/unLike';
      } else {
        apiUrl = 'community/dynamic/comment/saveLike';
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'commentId': commentId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> subscribe({
    required String id,
    required bool isSubscribe,
  }) async {
    try {
      String apiUrl = '';
      if (isSubscribe == true) {
        apiUrl = 'topic/cancel/subscribe';
      } else {
        apiUrl = 'topic/subscribe';
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'id': id,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<CommunityModel?> getDynamicInfo({
    required int dynamicId,
    CancelToken? cancelToken,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/dynamicInfo',
        queryMap: {
          'dynamicId': dynamicId,
        },
        token: cancelToken,
        complete: CommunityModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> buyDynamic(int dynamicId, {required int payType}) async {
    try {
      await httpInstance.post(
        url: 'community/dynamic/pur',
        body: {
          'dynamicId': dynamicId,
          'payType': payType,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<UserInfo?> getUserInfo({
    required int userId,
  }) async {
    try {
      final resp = await httpInstance.post<UserInfo>(
        url: 'user/base/info',
        body: {"userId": userId},
        complete: UserInfo.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<CommunityTopicModel?> getTopicInfo({
    required String topic,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/info',
        queryMap: {
          'topic': topic,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getTopic({
    required String classify,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'classify': classify,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getCommunityTopic() async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'post': true,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> communityRelease({
    required CommunityReleaseModel model,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'community/dynamic/release',
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<ArchiveModel>?> getArchiveRecord({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ArchiveModel>(
        url: 'user/archive/queryUserRecords',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ArchiveModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  /// 获取热门漫画
  /// [orderType] 1-最新 2-观看 3-收藏
  Future<List<ComicsBookModel>> getHotComics({
    required int orderType,
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'comics/base/findList',
        queryMap: {
          'orderType': orderType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: ComicsBookModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  Future<List<ActivityModel>?> getActivityList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ActivityModel>(
        url: 'activity/getActivityList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ActivityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommentDynamicModel>?> getCommentList({
    required int dynamicId,
    required int parentId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommentDynamicModel>(
        url: 'community/dynamic/commentList',
        queryMap: {
          'dynamicId': dynamicId,
          'parentId': parentId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommentDynamicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<ComicsBookModel>> getRecommends({
    required int comicsId,
    required int page,
    int pageSize = 30,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'comics/base/getRec',
        queryMap: {
          'comicsId': comicsId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: ComicsBookModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取漫画详情
  Future<ComicsBookModel?> getComicsDetails({
    required int comicsId,
  }) async {
    try {
      final resp = await httpInstance.get(
        url: 'comics/base/info',
        queryMap: {
          'comicsId': comicsId,
        },
        complete: ComicsBookModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///漫画 收藏或者取消收藏
  Future<bool> submitCollectOrCancel({
    required int comicsId,
    required bool isCollect,
  }) async {
    try {
      await httpInstance.post(
        url: 'comics/like/submit',
        body: {
          'comicsId': comicsId,
          'isLike': isCollect,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<ComicsChapterModel?> getChapterDetails(
      {required int chapterId}) async {
    try {
      final resp = await httpInstance.get(
        url: 'comics/base/chapterInfo',
        queryMap: {'chapterId': chapterId},
        complete: ComicsChapterModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }
}
