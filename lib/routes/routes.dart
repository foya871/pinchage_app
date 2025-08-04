/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-24 10:51:11
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-12 10:16:43
 * @FilePath: /pinchage_app/lib/routes/routes.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/easy_toast.dart';
import 'package:pinchage_app/model/ai/ai_models.dart';
import 'package:pinchage_app/model/classify/classify_models.dart';
import 'package:pinchage_app/model/community/community_model.dart';
import 'package:pinchage_app/model/station_model.dart';
import 'package:pinchage_app/model/tags_model.dart';
import 'package:pinchage_app/services/app_service.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/enum.dart';
import 'package:pinchage_app/views/ai/controllers/ai_home_page_controller.dart';
import 'package:web_socket_client/web_socket_client.dart';

import '../model/comics/comics_book.dart';

import '../views/player/controllers/video_play_controller.dart';
import '../zim/im_enum.dart';

abstract class Routes {
  Routes._();

  static const no_net_work = '/no_net_work';
  static const noSignal = '/no_signal';
  static const main = '/home';
  static const settingpage = '/mine/settingpage';
  static const stationDetailSorting = '/station/detail/sorting';
  static const stationDetailRanking = '/station/detail/ranking';
  static const contentWh = '/content/wh';
  static const rank = '/rank';
  static const login = '/login';
  static const minegroup = '/mine/group';
  static const register = '/mine/register';

  static const pointsDetailPage = '/mine/pointsDetailPage';

  static const minesmessageinformation = '/mine/minesmessageinformation';
  static const mineMessageCenter = '/mine/message/message_center'; //消息中心
  static const mineMessageDetail = '/mine/message/message_detail'; //会话详情
  static const mine_fans_followers = '/mine/fans_followers';
  static const mine_my_unlock_page = '/mine/myUnlockPage';
  static const mine_my_activity_page = '/mine/mine_my_activity_page';
  static const mine_my_activity_detial_page =
      '/mine/mine_my_activity_detail_page';
  static const mine_my_publish_page = '/mine/myPublishPage';
  static const mine_collect_page = '/mine/myCollectPage';
  static const mine_new_followers = '/mine/mine_new_followers';
  static const videoBox = '/videobox';
  static const scannercode = '/mine/scannercode';
  static const launch = '/launch';
  static const videoplay = '/videoplay';
  static const retrieveaccount = '/mine/retrieveaccount';
  static const portrayPlay = '/portray/play';
  static const portray = '/portray';
  static const search = '/search';
  static const searchResult = '/searchResult';
  static const tagVideos = '/tagVideos';
  static const producer = '/producer';
  static const creatorlist = '/creatorlist';
  static const starlist = '/starlist';
  static const shareRecord = '/shareRecord';
  static const annews = '/annews';
  static const commonplayer = '/commonplayer';
  static const webview = '/webview';

  static const addlitevideos = '/addlitevideos';
  static const choosetags = "/choosetags";
  static const addliteVideoRule = "/addliteVideoRule";

  ///home
  static const homeRecommend = '/homev/recommend';
  static const customCategory = '/custom/category';
  static const records = '/homev/records';

  ///community
  static const communityRelease = '/community/release';
  static const communityDetail = '/community/detail';
  static const communityTopicList = '/community/topicList';
  static const bloggerDetail = '/community/blogger/detail';
  static const topicDetail = '/community/topic/detail';
  static const favorite = '/mine/favorite';

  ///unbox
  static const unboxPage = '/unbox/unboxPage';

  ///engagement
  static const engagementDetail = '/engagement/engagementDetail';
  static const engagementStationMorePage =
      '/engagement/engagementStationMorePage';
  static const engagement_search = '/engagement/search';
  static const engagement_search_result = '/engagement/search/result';

  /// ai
  static const _aiPrefix = '/ai';
  static const aiHome = '$_aiPrefix/home';
  static const aiRecord = '$_aiPrefix/record';

  static const shortvideoplayer = '/shortvideoplayer';

  static const welfare = '/welfare';

  static const adultGameStrategy = '/adult/game/strategy';

  static const adultGameListByCollection = '/adult/game/list/by/collection';

  static const adultGameDetail = '/adult/game/detail';

  static const adultGameSearchResult = '/adult/game/search/result';

  static const audltGameSearchHot = '/audlt/game/search/hot';

  //comics
  static const bookshelf = '/bookshelf';

  // 抖音
  static const douYin = '/douyin';
  static const rainbowHot = '/rainbowHot';

  // 播单详情
  static const playlistDetail = '/playlistDetail';

  static const imageviewer = '/imageviewer';

  ///mine
  static const mineSetting = '/mine/setting'; //设置
  static const mineEdit = '/mine/edit'; //编辑资料
  static const vip = '/mine/vip'; // VIP
  static const mineRechargeRecord = '/mine/recharge_record'; //充值记录
  static const share = '/mine/share'; //分享
  static const mineFavorites = '/mine/favorites'; //收藏
  static const mineHistory = '/mine/history'; //历史记录
  static const minePurchase = '/mine/purchase'; //我的购买
  static const mineFollow = '/mine/follow'; //关注粉丝
  static const minePublish = '/mine/publish'; //我的发布
  static const mineLike = '/mine/like'; //我的点赞
  static const mineExchange = '/mine/exchange'; //领取兑换
  static const mineGroup = '/mine/group'; //加群开车
  static const mineEarnBysharing = '/mine/earn_by_sharing'; // 分享赚钱
  static const brokerCertification = '/mine/broker_certification'; // 分享赚钱
  static const myAppointment = '/mine/my_appointment'; // 我的预约
  static const edituserinfo = '/mine/edituserinfo'; // 我的预约

  static const meetComplaint = '/mine/meetComplaint'; // 投诉
  static const meetEvaluate = '/mine/meetEvaluate'; // 评价
  static const editusername = '/mine/editusername';

  /// 发现
  static const selectCity = '/discovery/selectCity'; //选择城市
  static const signin = '/discovery/signin'; //登录
  static const flowersRecord = '/discovery/flowers_record'; //探花实录
  static const exchangeRecord = '/discovery/exchangeRecord'; //兑换记录
  static const championship = '/discovery/championship'; // 一元夺魁
  static const historyrecord = '/discovery/championship/history'; // 往期记录
  static const privateCustom = '/discovery/privateCustom'; // 私人定制
  static const privateCustomDetail =
      '/discovery/privateCustom/detail'; // 私人定制详情
  static const privateCustomRelease =
      '/discovery/privateCustom/release'; // 私人定制发布
  static const privateCustomPlayRule =
      '/discovery/privateCustom/playRule'; // 私人定制玩法规则
  static const privateCustomMyDemand =
      '/discovery/privateCustom/myDemand'; // 私人定制我的需求
  static const privateCustomMyOrders =
      '/discovery/privateCustom/myOrders'; // 私人定制我的接单
  static const teaNakedChat = '/discovery/teaNakedChat'; //茶聊
  static const joinChat = '/discovery/joinChat'; //茶聊入驻

  static const merchant = '/discovery/merchant'; //入驻商家
  static const videoAuthentication = '/discovery/videoAuthentication'; //视频认证
  static const roleCenter = '/discovery/roleCenter'; //角色中心

  /// 登录
  static const meetDetail = '/meet/meetDetail'; //楼凤详情
  static const unlockRecord = '/meet/unlockRecord'; // 翻牌子解锁记录

  /// 漫画
  static const comics = '/meet/comics'; //漫画
  static const comicsDetails = '/meet/comics/details'; //漫画详情
  static const comicsContent = '/meet/comics/content'; //漫画内容

  /// 茶贴详情
  static const meetGirlUserDetail = '/meet/girl/user/detail'; //茶贴纸详情

  static const minesmessagelike = '/mine/minesmessagelike';
  static const minesmessagefollow = '/mine/minesmessagefollow';
  static const minesmessagecomment = '/mine/minesmessagecomment';
  static const minesmessagecreategroup = '/mine/minesmessagecreategroup';
  static const minesmessagegroupchatplaza = '/mine/minesmessagegroupchatplaza';
  static const minebloggerauthentication = '/mine/minebloggerauthentication';
  static const minesmessagesystemnotice = '/mine/minesmessagesystemnotice';
  static const mineIncomeList = '/mine/incomeList'; // 收益
  static const mineIncomeDetail = '/mine/incomeDetail'; // 收益详情
  static const minesprivatechatmessage = '/mine/minesprivatechatmessage';

  /// 真赚钱
  static const promotionRules = '/promotion/rules'; // 推广规则
  static const promotionShare = '/promotion/share'; // 分享
  static const promotionCertification = '/promotion/certification'; // 认证
  static const promotionPublish = '/promotion/publish'; //发布
  static const promotionPublishRules = '/promotion/publish/rules'; //发布规则
  static const promotionInvitedRecords = '/promotion/invitedReocrds'; // 邀请记录
  static const promotionGoldRecordsPage = '/promotion/GoldRecords'; //金币收益
  static const promotionWithdrawal = '/promotion/withdrawal'; // 提现

  /// 防骗指南
  static const guideToPreventingFraud = '/guide/to/preventing/fraud'; // 防骗指南
}

// 带参页面，统一写到这里
extension ToNamedWithParamsGet on GetInterface {
  offHome() => offNamed(Routes.main);

  toPlayVideo({required int videoId}) {
    if (Get.isRegistered<VideoPlayController>()) {
      final vc = Get.find<VideoPlayController>();
      vc.fetchVideoDetailByVideoId(videoId);
      until(
          (route) => (route.settings.name ?? '').startsWith(Routes.videoplay));
      return;
    }
    toNamed(Routes.videoplay, arguments: videoId);
  }

  toPortrayPlay({required int portrayPicId}) => toNamed(
        Routes.portrayPlay,
        parameters: {
          'portrayPicId': portrayPicId.toString(),
        },
      );

  toVideoBoxByURL({required String url}) =>
      toNamed(Routes.commonplayer, arguments: url);

  toStationDetail(StationModel station) {
    if (station.detailStyle == StationDetailStyle.rank) {
      toNamed(
        Routes.stationDetailRanking,
        arguments: {'station': station},
      );
    } else {
      toNamed(
        Routes.stationDetailSorting,
        arguments: {'station': station},
      );
    }
  }

  ///去搜索页面
  ///[classifyId] 分类id
  ///[videoType] 视频类型 1:长视频 2:短视频
  toSearchPage({required int classifyId}) => toNamed(Routes.search, arguments: {
        'classifyId': classifyId,
      });

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageviewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

  toShortVideoPlay(List<CommunityModel> items, {required int? initId}) =>
      toNamed(
        Routes.shortvideoplayer,
        arguments: {'videos': items, 'initId': initId},
      );

// toProductDetail({required int id}) => toNamed(
//       Routes.productDetail,
//       parameters: {'id': id.toString()},
//     );

// toResourceDetail({required int id}) => toNamed(
//       Routes.resourceDetail,
//       parameters: {'id': id.toString()},
//     );

  toCommunityDetail({
    required int dynamicId,
    // required List<CommunityModel> communityList,
  }) =>
      toNamed(
        Routes.communityDetail,
        arguments: {
          'dynamicId': dynamicId,
          // 'communityList': communityList,
        },
      );

  toBloggerDetail({required int userId}) =>
      toNamed(Routes.roleCenter, arguments: {'userId': userId});

  toIncomeItemDetail({required int id, required int dataType}) => toNamed(
        Routes.mineIncomeDetail,
        parameters: {
          'id': '$id',
          'dataType': '$dataType',
        },
      );

  toReleaseCommunity({required int pageType}) => toNamed(
        Routes.communityRelease,
        parameters: {
          'pageType': '$pageType',
        },
      );

  toTopicDetail({required String topic}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'topic': topic,
        },
      );

  toEngagementDetail({required int meetUserId}) => toNamed(
        Routes.engagementDetail,
        parameters: {
          'meetUserId': '$meetUserId',
        },
      );

  toEngagementStationMore(
          {required int stationId, required String stationName}) =>
      toNamed(
        Routes.engagementStationMorePage,
        parameters: {
          'stationId': '$stationId',
          'stationName': stationName,
        },
      );

  toGameDetail(int id) => toNamed(
        Routes.adultGameDetail,
        parameters: {
          "id": id.toString(),
        },
      );

  toAdultGameSearchResultByWord(String word) => toNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toAdultGameSearchResultByWordReplace(String word) => offNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toPlaylistDetail(int playlistId) =>
      toNamed(Routes.playlistDetail, arguments: {'playlistId': playlistId});

  toShare() => toNamed(Routes.share);

  ///去会员界面
  toVip() => toNamed(Routes.vip, arguments: 0);

  toWallet() => toNamed(Routes.vip, arguments: 1);

  toRank(ClassifyModel classify, ShiPinRankType rankType, String title) =>
      toNamed(
        Routes.rank,
        arguments: {'classify': classify, 'rankType': rankType, "title": title},
      );

  toTagVideos(TagsModel tag, {ClassifyModel? classify, bool? short}) =>
      toNamed(Routes.tagVideos, arguments: {
        'tag': tag,
        'classify': classify,
        'short': short,
      });

  ///楼凤详情
  toMeetDetail({required int meetUserId}) {
    toNamed(Routes.meetDetail, arguments: {
      "meetUserId": meetUserId,
    });
  }

  //去漫画详情
  toComicsDetail(
      {required int comicsId, ComicsBookModel? model, bool isPrevent = false}) {
    toNamed(
      Routes.comicsDetails,
      preventDuplicates: isPrevent,
      arguments: {
        'comicsId': comicsId,
        'comicsModel': model,
      },
    );
  }

  //去漫画阅读内容
  toComicsContent(
      {required ChapterList chapter,
      required ComicsBookModel comics,
      List<ChapterList>? chapters}) {
    toNamed(Routes.comicsContent, arguments: {
      'chapter': chapter,
      'comics': comics,
      'chapters': chapters,
    });
  }

  toPrivateChatMessage(
          {required String logo, required String name, required int userid}) =>
      toNamed(Routes.minesprivatechatmessage, arguments: {
        'logo': logo,
        'name': name,
        'userid': userid,
      });

  /// 茶贴详情
  toMeetGirlUserDetail({required int meetUserId}) {
    //66007
    //66003
    //66001
    //66000
    //都可以解锁
    //66035 这个是约炮 也是直接解锁
    // 66040 可预约的裸聊
    // 66052
    // 65660
    //66007 有评价
    // int jumpMeetUserId = meetUserId != 0 ? 66007 : meetUserId;

    // showToast('当前的茶贴ID_${jumpMeetUserId}_是固定的,后续要更改');

    toNamed(
      Routes.meetGirlUserDetail,
      arguments: {'meetUserId': meetUserId},
    );
  }

  /// 往期记录
  toHistoryRecord({int type = 0}) =>
      toNamed(Routes.historyrecord, arguments: {'type': type});

  /// 私人定制详情
  toPrivateCustomDetail({required int privateId}) =>
      toNamed(Routes.privateCustomDetail, arguments: {'privateId': privateId});

  // 认证: 1: 商家认证, 2: 个人认证, 3: 城市代理认证
  toCertifition({int type = 1}) =>
      toNamed(Routes.promotionCertification, arguments: type);

  // 推广发布: 0: 茶友分享, 1: 商家发布, 2: 个人发布, 3: 城市代理发布
  toPublish({int type = 1}) =>
      toNamed(Routes.promotionPublish, arguments: type);

  //去消息详情
  toMessageDetail({
    required int conversationId,
    IMMessageType conversationType = IMMessageTypeEnum.USER,
    IMMessageType meetingId = "",
  }) {
    var user = Get.find<UserService>();
    if (!user.isVIP) {
      Get.toVip();
      return;
    }
    toNamed(Routes.mineMessageDetail, arguments: {
      IMMessageParamEnum.CONVERSATION_ID: conversationId,
      IMMessageParamEnum.CONVERSATION_TYPE: conversationType,
      IMMessageParamEnum.MEETING_ID: meetingId,
    });
  }

  /// 角色中心
  toUserDetail({required int userId}) {
    toNamed(Routes.roleCenter, arguments: {'userId': userId});
  }

  // 投诉 type: 1-帖子、2-订单, tradeNo: 订单ID
  toMeetComplaint({
    required int meetUserId,
    String? tradeNo,
    required int type,
  }) {
    toNamed(Routes.meetComplaint, arguments: {
      "meetUserId": meetUserId,
      "tradeNo": tradeNo,
      "type": type,
    });
  }

  // 评价 tradeNo: 订单ID
  toMeetEvaluate({
    required int meetUserId,
    String? tradeNo,
  }) {
    toNamed(Routes.meetEvaluate, arguments: {
      "meetUserId": meetUserId,
      "tradeNo": tradeNo,
    });
  }
}
