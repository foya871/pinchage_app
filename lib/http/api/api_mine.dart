part of 'api.dart';

extension ApiMine on _Api {
  ///用户注册||用户登陆
  ///[isRegister] true 注册   false 登陆
  Future<UserInfo?> userRegisterLogin({
    required isRegister,
    required String account,
    required String password,
  }) async {
    try {
      final response = await httpInstance.post(
        url: isRegister ? 'user/register' : 'user/account/login',
        body: {'account': account, 'password': password},
        complete: UserInfo.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取我的相关的综合数据
  ///[type] 1:我的收藏 2:我的浏览 3:我的购买 4:我的点赞
  Future<List<CommunityModel>?> getMyPersonList({
    required int sign,
    required int status,
    required int page,
    required String userId,
    int pageSize = 30,
  }) async {
    //我的发布茶帖裸聊接口
    String url = 'community/dynamic/person/list';
    try {
      final response = await httpInstance.get<CommunityModel>(
        url: url,
        queryMap: {
          'sign': sign,
          'page': page,
          'userId': userId,
          'pageSize': pageSize,
          'status': status,
        },
        complete: CommunityModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取我的相关的综合数据
  ///[type] 1:我的收藏 2:我的浏览 3:我的购买 4:我的点赞
  Future<List<MeetUserModel>?> getMyLikeList({
    required int releaseUserType,
    required int page,
    required String userId,
    int pageSize = 30,
  }) async {
    //我的发布茶帖裸聊接口
    String url = 'meet/user/like/list';
    try {
      final response = await httpInstance.get<MeetUserModel>(
        url: url,
        queryMap: {
          'page': page,
          'userId': userId,
          'pageSize': pageSize,
          'releaseUserType': releaseUserType,
        },
        complete: MeetUserModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取我的相关的综合数据
  ///[type] 1:我的收藏 2:我的浏览 3:我的购买 4:我的点赞
  Future<List<MyPublishCellModelData>?> getMyIntegrates({
    required int type,
    required int sign,
    required int page,
    int pageSize = 30,
  }) async {
    //我的发布茶帖裸聊接口
    String url = 'user/meet/userReleaseList';
    try {
      final response = await httpInstance.get(
        url: url,
        queryMap: {
          'sign': sign,
          'page': page,
          'pageSize': pageSize,
          'type': 1,
          'status': 1,
          "releaseUserType": 0
        },
        complete: MyPublishCellModelData.fromMap,
      );

      return response;
    } catch (e) {
      return null;
    }
  }

  ///修改资料
  Future<bool> modifyInfo({
    String? age,
    String? bgImg,
    String? code,
    int? gender,
    String? logo,
    String? nickName,
    String? personSign,
  }) async {
    Map<String, dynamic> body = {};
    if (age != null && age.isNotEmpty) {
      body['age'] = age;
    }
    if (bgImg != null && bgImg.isNotEmpty) {
      body['bgImg'] = bgImg;
    }
    if (code != null && code.isNotEmpty) {
      body['code'] = code;
    }
    if (gender != null && gender != 0) {
      body['gender'] = gender;
    }
    if (logo != null && logo.isNotEmpty) {
      body['logo'] = logo;
    }
    if (nickName != null && nickName.isNotEmpty) {
      body['nickName'] = nickName;
    }
    if (personSign != null && personSign.isNotEmpty) {
      body['personSign'] = personSign;
    }

    try {
      await httpInstance.post(
        url: 'user/modify/info',
        body: body,
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///获取分享链接
  Future<ShareRespModel?> getShareLink() async {
    final resp = await httpInstance.get<ShareRespModel>(
      url: 'user/shared/link',
      complete: ShareRespModel.fromJson,
    );
    return resp;
  }

  ///获取代理用户业绩
  Future<UserProxyDataModel?> getUserProxyData() async {
    try {
      final resp = await httpInstance.get(
          url: "user/proxy/data", complete: UserProxyDataModel.fromJson);
      return resp;
    } catch (e) {
      return null;
    }
  }

  ///获取消息通知内容
  Future<List<MessageNoticeContentModel>> getMessageContents(
      {int? informationType, required int page}) async {
    try {
      List<MessageNoticeContentModel> resp = await httpInstance.get(
          url: "information/user/notice",
          queryMap: {
            "informationType": informationType,
            "page": page,
            "pageSize": 20,
          },
          complete: MessageNoticeContentModel.fromJson);
      return resp;
    } catch (_) {
      return [];
    }
  }

  Future<bool> messageFollowAttention({
    required int toUserId,
    required bool isAttention,
  }) async {
    try {
      String apiUrl = '';
      if (isAttention == true) {
        apiUrl = "user/attention/cancel";
      } else {
        apiUrl = "user/attention";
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

  ///删除某个聊天
  Future<bool> deleteItem(int toUserId) async {
    try {
      final resp = await httpInstance.post(url: "privateChat/delChat", body: {
        "toUserId": toUserId,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  //用户收藏视频
  Future<List<VideoBaseModel>?> getUserFavoritesList({
    required int page,
    required int pageSize,
    int? videoMark, //1-长视频 2-短视频
    int? userId,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/userFavorites',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'videoMark': videoMark,
          'userId': userId
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //用户收藏资源
  Future<List<ResourceModel>?> getUserFavoritesResourceList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ResourceModel>(
        url: 'resource/userLikeList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ResourceModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  //清理用户观看/收藏/购买/下载记录
  Future<bool> clearUserRecord({
    required int type,
    required List<int> videoIds,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'video/clearUserRecord',
        body: {
          'type': type, //清理类型:1-观看2-收藏3-购买4-下载
          'videoIds': videoIds,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //删除资源
  Future<bool> clearUserResource({
    required List<int> resourceIds,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: 'resource/delLike',
        body: {
          'resourceIds': resourceIds,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //用户收藏的合集
  Future<List<CollectionBaseModel>?> getUserFavoritesCollectList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CollectionBaseModel>(
        url: 'bloggerCollection/userFavorites',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CollectionBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///获取聊天列表
  Future<ChatItemMessageModel> getInformationUserNotice({
    required int page,
  }) async {
    try {
      ChatItemMessageModel resp = await httpInstance.get(
        url: 'information/user/notice',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: ChatItemMessageModel.fromJson,
      );
      return resp;
    } catch (e) {
      return ChatItemMessageModel.fromJson({});
    }
  }

  ///获取群分类
  Future<List<GroupClassificationModel>> getGroupCLassification() async {
    try {
      List<GroupClassificationModel> resp = await httpInstance.get(
          url: "chatRoom/classify/List",
          complete: GroupClassificationModel.fromJson);
      return resp;
    } catch (_) {
      return [];
    }
  }

  ///获取聊天列表
  Future<List<ChatItemMessageModelData>> getChatList({
    required int page,
  }) async {
    try {
      List<ChatItemMessageModelData> resp =
          await httpInstance.get<ChatItemMessageModelData>(
        url: 'information/user/notice',
        queryMap: {
          'page': page,
          'pageSize': 20,
        },
        complete: ChatItemMessageModelData.fromJson,
      );
      return resp;
    } catch (e) {
      return [];
    }
  }

  ///获取社区列表
  ///[status] 1-审核中，2-审核通过，3-审核拒绝
  Future<List<CommunityModel>> getUserDynamicLists({
    required int userId,
    required int page,
    int pageSize = 20,
    int dynamicType = 0,
    int status = 0,
  }) async {
    Map<String, dynamic> request = {
      'page': page,
      'pageSize': pageSize,
      'userId': userId
    };
    if (status > 0) {
      request['status'] = status;
    }
    try {
      final response = await httpInstance.get(
        url: 'community/dynamic/person/list',
        queryMap: request,
        complete: CommunityModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///获取用户消息/全部(不含系统)
  Future<List<MessageConterModel>?> getUserMessageList({
    required int informationType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<MessageConterModel>(
        url: "information/user/notice",
        queryMap: {
          "page": page,
          "pageSize": pageSize,
          "informationType": 6,
        },
        complete: MessageConterModel.fromJson,
      );
      return resp;
    } catch (_) {
      return [];
    }
  }

  ///获取聊天室列表
  Future<List<GroupChatroomModel>> getGroupChatRooms(
      {String? classifyName, required int page}) async {
    try {
      List<GroupChatroomModel> resp = await httpInstance.get(
          url: "chatRoom/list",
          queryMap: {
            "classifyName": classifyName,
            "page": page,
            "pageSize": 20,
          },
          complete: GroupChatroomModel.fromJson);
      return resp;
    } catch (_) {
      return [];
    }
  }

  ///发送私聊消息
  Future<bool> sendPrivateChatMessage(
      {String? content, List<String>? imgs, required int toUserId}) async {
    try {
      final resp = await httpInstance.post(url: "privateChat/send", body: {
        "toUserId": toUserId == 0 ? null : toUserId,
        "imgs": imgs,
        "content": content,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  ///获取私聊消息列表
  Future<PrivateChatmessageListModel?> getPrivateChatMessage(
      {int? lastId, int? toUserId}) async {
    try {
      final resp = await httpInstance.get(
        url: "privateChat/messageList",
        queryMap: {
          "lastId": lastId == 0 ? null : lastId,
          "pageSize": 20,
          "toUserId": toUserId,
        },
        complete: PrivateChatmessageListModel.fromJson,
        requestEntireModel: true,
      );
      if (resp != null) {
        return resp;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  ///创建聊天室
  Future<bool> createGroup(
      String classifyName, String info, String roomName) async {
    try {
      final resp = await httpInstance.post(url: "chatRoom/create", body: {
        "classifyName": classifyName,
        "info": info,
        "roomName": roomName,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  //G圈收藏列表
  Future<List<CommunityDateModel>?> getFavoriteCommunityDataList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityDateModel>(
        url: 'community/dynamic/userFavorite',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityDateModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  // 用户/经纪人 预约记录列表
  Future<List<ReservationRecordModel>?> getReservationRecordList({
    required int page,
    required int pageSize,
    required bool self,
    required int status,
    required int type,
  }) async {
    try {
      final resp = await httpInstance.get<ReservationRecordModel>(
        url: 'user/meet/reservationRecordList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'self': self,
          'status': status,
          'type': type
        },
        complete: ReservationRecordModel.fromMap,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  ///会员卡和金币列表
  Future<VipGoldTypeModel?> getVipGoldCards() async {
    try {
      final response = await httpInstance.get(
        url: 'user/vip/card/list',
        complete: VipGoldTypeModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///获取充值记录
  ///[tranType] 2:VIP记录 3:金币记录
  Future<List<RecordModel>> geRechargeRecordList({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'user/acc/userTranList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: RecordModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///投诉
  Future<bool> addComplaint({
    List<String>? feedbackImg,
    String? info,
    required int meetUserId,
    required int reason,
    String? tradeNo,
    required int type,
  }) async {
    try {
      await httpInstance.post(
        url: "meet/user/complaint/addComplaint",
        body: {
          "feedbackImg": feedbackImg,
          "info": info,
          "meetUserId": meetUserId,
          "reason": reason,
          "tradeNo": tradeNo,
          "type": type,
        },
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  ///评价
  Future<bool> addFeedback({
    List<String>? feedbackImg,
    required String info,
    int? meetUserId,
    required int appearanceLevel,
    required String tradeNo,
    required int serveLevel,
  }) async {
    try {
      await httpInstance.post(
        url: "meet/user/feedback/addFeedback",
        body: {
          "feedbackImg": feedbackImg,
          "info": info,
          "meetUserId": meetUserId,
          "appearanceLevel": appearanceLevel,
          "tradeNo": tradeNo,
          "serveLevel": serveLevel,
        },
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}
