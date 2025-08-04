part of 'api.dart';

extension ApiDiscovery on _Api {
  Future<List<MeetUserModel>> fetchMeetUserList({
    required int page,
    required int
        sortType, //0-最新发布 1-最多解锁(最多预约) 2-最多收藏 3-随机排序 4-价格最低 5-价格最高 6-评价最高
    String? cityName,
    String? meetUserType,
    String? provinceName,
    int? startScore,
    int? endScore,
    int pageSize = 20,
    int? releaseUserType,
    int type = 1,
    bool? videoCert,
    Map<String, dynamic>? filterMap,
  }) async {
    Map<String, dynamic> queryMap = {
      "page": page,
      "pageSize": pageSize,
      'type': type,
      'sortType': sortType,
      'releaseUserType': releaseUserType,
      'cityName': cityName,
      'meetUserType': meetUserType,
      'provinceName': provinceName,
      'startScore': startScore,
      'endScore': endScore,
      'videoCert': videoCert,
    };
    if (filterMap != null) {
      queryMap.addAll(filterMap);
    }

    try {
      final resp = await httpInstance.get(
          url: "meet/user/list",
          queryMap: queryMap,
          complete: MeetUserModel.fromJson);
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  // 筛选条件
  Future<FilterCriteriaModel?> getFilterList() async {
    try {
      final response = await httpInstance.get(
        url: 'meet/user/getFilterCriteria',
        complete: FilterCriteriaModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  //私人定制  false-取消 true-完成
  Future<bool> privateCancelOrDone({
    required bool choose,
    required int privateId,
  }) async {
    try {
      await httpInstance.post(
        url: 'private/cancelOrDone',
        body: {
          'choose': choose,
          'privateId': privateId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  //私人定制  获取列表
  Future<List<PrivateCustomModel>> getPrivateCustomList({
    required int page,
    required int pageSize,
    required int status,
    int? privateType,
    String? city,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'private/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'privateType': privateType,
          'status': status,
          'city': city,
        },
        complete: PrivateCustomModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  //私人定制  获取详情
  Future<PrivateCustomModel?> getPrivateCustomDetail({
    required int privateId,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'private/details',
        queryMap: {
          'privateId': privateId,
        },
        complete: PrivateCustomModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  //私人定制  抢单
  Future<Map<String, dynamic>> privateGrabOrder({
    required int privateId,
  }) async {
    try {
      await httpInstance.post(
        url: 'private/grabOrder',
        body: {
          'privateId': privateId,
        },
      );
      return {'result': true};
    } catch (e) {
      if (e is Map) {
        return {'result': false, 'code': e['code']};
      }
      return {'result': false, 'code': 0};
    }
  }

  //私人定制  我的需求/接单
  Future<List<PrivateCustomModel>> getPrivateMyOrderList({
    required int page,
    required int pageSize,
    required int mySplit, //1-我的需求，2-我的接单
    required int status, //0-待接单，1-进行中 2-已完成，3-取消
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'private/myPostOrGrab',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'mySplit': mySplit,
          'status': status,
        },
        complete: PrivateCustomModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  //私人定制  发布需求
  Future<bool> privatePostOrder({
    required int privateType, //1-楼凤 2-外围 3-兼职 4-包养 5-会所 6-男tong
    required String title,
    required String address,
    required String city,
    required String province,
    required String consumption, //消费预算
    required String information, //重要信息
    required String instructions, //具体要求
    required int price, //预约价格
  }) async {
    try {
      await httpInstance.post(
        url: 'private/post',
        body: {
          'privateType': privateType,
          'title': title,
          'address': address,
          'city': city,
          'province': province,
          'consumption': consumption,
          'information': information,
          'instructions': instructions,
          'price': price,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 一元夺魁 投注
  Future<bool> winnerBet({
    required int numberId, //期数
    required int numberType, // 1小 2中 3大
    required int price, // 投注金额
  }) async {
    try {
      await httpInstance.post(
        url: 'winner/bet',
        body: {
          'numberId': numberId,
          'numberType': numberType,
          'price': price,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 一元夺魁 夺魁列表(小中大)
  Future<List<WinnerBetModel>> getWinnerList() async {
    try {
      final response = await httpInstance.get(
        url: 'winner/betList',
        complete: WinnerBetModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  // 一元夺魁 往期记录
  Future<List<HistoryBetModel>> getWinnerHistoryList({
    required int page,
    required int pageSize,
    required int numberType, // 1小 2中 3大
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'winner/history',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'numberType': numberType,
        },
        complete: HistoryBetModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  // 一元夺魁 投注记录
  Future<List<UserBetModel>> getWinnerBetList({
    required int numberId, //期数
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'winner/list',
        queryMap: {
          'numberId': numberId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: UserBetModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  // 一元夺魁 上期中奖信息
  Future<List<LastWinnerModel>> getWinnerLastWinInfo() async {
    try {
      final response = await httpInstance.get(
        url: 'winner/winnerLast',
        complete: LastWinnerModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  // 验查报告
  Future<List<ReportModel>> getFeedbackList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'meet/user/feedback/getFeedbackList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ReportModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///全部经纪人
  Future<List<BrokerModel>> getAllBrokerList({
    required int page,
    required int pageSize,
    required int sortType, //1-全部 2-入驻 3-推荐
  }) async {
    try {
      final response = await httpInstance.get(
        url: 'broker/allBroker',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'sortType': sortType,
        },
        complete: BrokerModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///本月王牌经纪人
  Future<List<BrokerModel>> getFeaturedBrokerList() async {
    try {
      final response = await httpInstance.get(
        url: 'broker/featuredBroker',
        complete: BrokerModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///经纪人备注
  Future<bool> brokerRemark(
    BrokerRemarkModel brokerRemark,
  ) async {
    try {
      await httpInstance.post(
        url: 'broker/brokerRemark',
        body: brokerRemark.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  ///签到列表
  Future<CheckinModel?> getCheckin() async {
    try {
      final response = await httpInstance.get(
        url: 'checkin/list',
        complete: CheckinModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }

  ///点击签到
  Future<bool> clickToCheckin() async {
    try {
      await httpInstance.get(url: 'checkin/clickToCheckin');

      return true;
    } catch (e) {
      return false;
    }
  }

  //签到 积分记录
  Future<List<PointsDetailModel>> getCheckinRewardInfo() async {
    try {
      final resp = await httpInstance.get<PointsDetailModel>(
        url: 'checkin/rewardInfo',
        complete: PointsDetailModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return [];
    }
  }

  /// 获取每日任务列表
  Future<List<DailyFitModel>> getDailyFitList() async {
    try {
      final response = await httpInstance.get(
        url: 'dailyFitUser/fitUserInfo',
        complete: DailyFitModel.fromJson,
      );
      return response ?? [];
    } catch (e) {
      return [];
    }
  }

  ///积分兑换列表
  Future<List<ScoreExchangeModel>> getExchangeList() async {
    try {
      final response = await httpInstance.get(
        url: 'PrizeRedemption/list',
        complete: ScoreExchangeModel.fromJson,
      );
      return response;
    } catch (e) {
      return [];
    }
  }

  ///积分兑换
  Future<bool> clickExchange(ScoreExchangeModel model) async {
    try {
      await httpInstance.post(
        url: 'PrizeRedemption/clickRedeem',
        body: model.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // 获取落单价格
  Future<LuoPriceInfoModel?> getLuoPriceInfo() async {
    try {
      final response = await httpInstance.get(
        url: 'meet/user/getLuoPriceInfo',
        complete: LuoPriceInfoModel.fromJson,
      );
      return response;
    } catch (e) {
      return null;
    }
  }
}
