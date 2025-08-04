/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:56:27
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /pinchage_app/lib/views/player/controllers/video_play_controller.dart
 */

import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/components/diolog/loading/loading_view.dart';
import 'package:pinchage_app/env/environment_service.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/advertisements/ad_resp_model.dart';
import 'package:pinchage_app/model/play/cdn_model.dart';
import 'package:pinchage_app/model/play/video_detail_model.dart';
import 'package:pinchage_app/services/user_service.dart';
import 'package:pinchage_app/utils/enum.dart';
import 'package:pinchage_app/utils/initAdvertisementInfo.dart';
import 'package:pinchage_app/utils/logger.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import '../../../components/announcement/announcement.dart';
import '../../../components/popup/bottomsheet/base_confirm_buy_bottom_sheet.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';

class VideoPlayController extends GetxController
    with StateMixin, GetSingleTickerProviderStateMixin {
  static const aspRatio = 400 / 236.0;

  static double get videoH => Get.width / aspRatio;

  ///播放器初始化
  RxBool playerInitialized = false.obs;

  Rx<VideoDetail> video = VideoDetail.fromJson({}).obs;
  RxList<VideoBaseModel> guessLikeItems = <VideoBaseModel>[].obs;

  ///左下角倒计时广告
  int timerAdCount = 0;
  RxBool showTimerAd = false.obs;
  Timer? timerTimer;
  AdvertisementInfos timerAd = AdvertisementInfos.fromJson({});

  bool get _timerAdIsNull =>
      timerAd.adId == AdvertisementInfos.fromJson({}).adId;

  int get _videoId => video.value.videoId ?? 0;

  bool get videoEmpty =>
      video.value.videoId == VideoDetail.fromJson({}).videoId;

  ///获取播放地址
  String get _playPath => Environment.buildAuthPlayUrlString(
      videoUrl: video.value.videoUrl,
      id: video.value.cdnRes?.id,
      authKey: video.value.authKey);

  bool showVipPermission = false;

  ///是否是第一次进入播放页
  bool _fisrtIn = true;

  ///刷新
  void _updateUI() => update();

  ///暂停广告
  AdvertisementInfos stopAd = AdvertisementInfos.fromJson({});

  bool get _stopAdIsNull => stopAd.adId == AdvertisementInfos.fromJson({}).adId;
  RxBool showStopAd = false.obs;

  /// player相关
  VideoController? playerVC;
  Player? player;
  StreamSubscription<bool>? _completePosSubs;
  StreamSubscription<bool>? _playingSubs;

  late TabController tabController;

  ///记录一开始播放了
  bool _start2Play = false;

  ///左下角倒计时
  _timerAdStart() {
    if (!_timerAdIsNull && !showTimerAd.value) {
      showTimerAd.value = true;
      timerTimer = Timer.periodic(
        const Duration(seconds: 1),
        (timer) {
          if (timerAdCount > 0) {
            timerAdCount -= 1;
          } else {
            timer.cancel();
            showTimerAd.value = false;
          }
          _updateUI();
        },
      );
    }
  }

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    Get.find<UserService>().updateAPIAssetsInfo();
    final videoId = Get.arguments;
    assert(videoId != null && videoId is int, 'videoId illegal!');
    fetchVideoDetailByVideoId(videoId);
    super.onInit();
  }

  ///切换播放源
  fetchVideoDetailByVideoId(int videoId) async {
    if (_fisrtIn) change(null, status: RxStatus.loading());
    final resp = await Api.fetchVideoDetailByVideoId(videoId: videoId);
    if (_fisrtIn) change(null, status: RxStatus.success());
    if (resp == null) return;
    video.value = resp;
    _updateUI();
    _changePlayPath(resp.playerPath);
    fetchGuessLikeList(videoId: videoId);
  }

  ///更换播放源
  _changePlayPath(String videoURL) async {
    _resetBeforePlay();
    if (player == null) {
      _initPlayController(videoURL);
    } else {
      await _reportHistory();
      await player?.pause();
      await player?.stop();
      player?.open(Media(videoURL), play: true).then((___) {
        playerInitialized.value = true;
        _updateUI();
      });
    }
    // ///弹广告
    if (_fisrtIn) {
      showAllEntranceAds(
        justBullet: true,
        dismissAction: () {
          player?.play();
          _fisrtIn = false;
        },
      );
    } else {
      _fisrtIn = false;
    }
  }

  void _resetBeforePlay() {
    _start2Play = false;
    playerInitialized.value = false;
    showVipPermission = false;

    ///暂停广告
    stopAd = AdvertisementInfos.fromJson({});
    final items = initSequenceAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);
    if (items.isNotEmpty) {
      final randomIndex = Random().nextInt(items.length);
      stopAd = items[randomIndex];
    }

    ///倒计时广告
    timerTimer?.cancel();
    showTimerAd.value = false;
    timerAd = AdvertisementInfos.fromJson({});
    final _ = initWeightAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);
    if (_ != null) {
      timerAd = _;
      timerAdCount = _.minStaySecond ?? 15;
    }
  }

  ///初始化播放器
  _initPlayController(String videoURL) {
    logger.d("playPath:>>>>$videoURL");
    final config = PlayerConfiguration(
      muted: false, //web下静音可以实现自动播放
      title: '',
      osc: true,
      ready: () {
        playerInitialized.value = true;
        _updateUI();
      },
    );
    player = Player(configuration: config);
    playerVC = VideoController(player!);
    player!.open(Media(videoURL));
    _addVideoListeners();
  }

  ///添加监听器
  void _addVideoListeners() {
    ///是否正在播放
    _playingSubs = player!.stream.playing.listen((event) {
      if (event) {
        ///正在播放
        if (!_start2Play) {
          _start2Play = true;
          _timerAdStart();
        }
        if (showStopAd.value) {
          showStopAd.value = false;
          _updateUI();
        }
      } else {
        ///暂停了
        if (!showStopAd.value && !_stopAdIsNull && _start2Play) {
          showStopAd.value = true;
          _updateUI();
        }
      }
    });

    ///播放完成
    _completePosSubs = player!.stream.completed.listen((event) {
      if (event) {
        // if (video.value.canWatch == false) {
        //   if (isVipVideo) {
        //     ///vip购买
        //     if (showVipPermission) {
        //       showVipPermission = true;
        //       _updateUI();
        //     }
        //   } else {
        //     showBuyPermissionBox();
        //   }
        // }
      }
    });
  }

  bool get isVipVideo => video.value.reasonType == VideoReasonTypeValueEnum.VIP;

  bool get isPurVideo =>
      video.value.reasonType == VideoReasonTypeValueEnum.NeedPay;

  void showBuyPermissionBox() {
    BaseConfirmBuyBottomSheet(
        priceText: "${video.value.price ?? 0}金币",
        onTapPay: (int payType) {
          _buyAction(payType: payType, purSuccess: () => Get.back());
        },
        onTapRecharge: () {
          Get.toWallet();
        }).show();
  }

  ///卸载定时器和监听器
  void _unLoadSubscriptions() {
    timerTimer?.cancel();
    _playingSubs?.cancel();
    _completePosSubs?.cancel();
  }

  @override
  void onClose() {
    _unLoadSubscriptions();
    _reportHistory();
    tabController.dispose();
    logger.d("destroy called,release memory!");
    player?.dispose();
    super.onClose();
  }

  ///切换线路
  void changeLine(CdnRsp resp) {
    video.value.cdnRes = resp;
    _changePlayPath(_playPath);
  }

  ///业务操作接口处理

  ///猜你喜欢
  fetchGuessLikeList({required int videoId}) async {
    if (_fisrtIn) {
      final items = await Api.fetchGuessLikeVideoList(videoId: videoId);
      if (items != null) {
        guessLikeItems.value = items;
        _updateUI();
      }
    } else {
      ///
      final items = await LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            return await Api.fetchGuessLikeVideoList(videoId: videoId);
          });
      if (items?.isNotEmpty == true) {
        guessLikeItems.value = items!;
        _updateUI();
      }
    }
  }

  //点赞
  toggleLike() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleVideoLike(_videoId, like: video.value.like!);
        });
    if (resp) {
      video.value.like = !video.value.like!;
      video.value.likes =
          video.value.like! ? video.value.likes! + 1 : video.value.likes! - 1;
      _updateUI();
    }
  }

  ///收藏
  toggleFav() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleVideoFav(_videoId, fav: video.value.favorite);
        });
    if (resp) {
      video.value.favorite = !video.value.favorite!;
      video.value.fakeFavorites = video.value.favorite!
          ? video.value.fakeFavorites! + 1
          : video.value.fakeFavorites! - 1;
      _updateUI();
    }
  }

  /// 购买
  _buyAction({int payType = 1, VoidCallback? purSuccess}) async {
    final service = Get.find<UserService>();
    final isPay = payType == 1;
    final ok = isPay
        ? service.checkGold(video.value.price!)
        : service.checkLuoLiCoin(video.value.price! * 10);
    if (!ok) {
      final type = isPay ? '金币' : '萝莉币';
      final msg = isPay ? '$type不足，请前往充值' : '萝莉币不足，快去做任务赚取萝莉币吧 ';

      showAlertDialog(Get.context!,
          title: '温馨提示',
          message: msg,
          leftText: '取消',
          rightText: isPay ? '充值' : '去做任务', onRightButton: () {
        if (isPay) {
          Get.toVip();
        } else {
          // Get.toNamed(Routes.mineLottery);
        }
      });
      return;
    }

    final purResult = await LoadingView.singleton.wrap(
      context: Get.context!,
      asyncFunction: () async {
        return await Api.purVideo(
          videoId: _videoId,
          payType: payType,
        );
      },
    );
    if (purResult) {
      purSuccess?.call();
      video.value.canWatch = true;
      fetchVideoDetailByVideoId(_videoId);
    }
  }

  ///关注
  feedBack({required String title, VoidCallback? done}) async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.feedVideo(videoId: _videoId, title: title);
        });
    if (result) showToast("感谢您的反馈！");
    Get.back();
  }

  ///上报观影记录
  _reportHistory() async {
    if (player == null || videoEmpty) return;
    if (video.value.canWatch == false) return;
    final postion = player!.state.position.inSeconds;
    if (postion < 5) return;
    //上报
    await Api.uploadWatchRc(
        duration: video.value.playTime ?? 0,
        lookType: _lookType(),
        videoId: _videoId,
        progress: postion);
  }

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int _lookType() {
    /////视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = video.value.videoType!;
    switch (n) {
      case 0:
        return 1;
      case 1:
        return 2;
      case 2:
        return 3;
      default:
        return 0;
    }
  }
}
