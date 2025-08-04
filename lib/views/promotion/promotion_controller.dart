import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/promotion/invite_model.dart';
import 'package:pinchage_app/model/promotion/promotion_stat_model.dart';

class PromotionController extends GetxController
    with GetTickerProviderStateMixin {
  final descriptions = [
    "复制你的推广链接，或者保存你的推广二维码，分享给好友，你的好友注册成功后即可获得积分奖励，如果你的好友充值了你将会得到返佣，零误判，超精准，不丢失任何一个有效下级，充值返佣无上限。",
    "1. 例如你推广给A好友，A好友成功注册后你将获得积分奖励，A好友充值任意金额你将得到返佣30%",
    "2. A好友再分享给B用户，B用户充值任意金额你将得到返佣15%",
    "3. B好友再分享给C用户，C用户充值任意金额你将得到返佣8%",
    "无任何封顶上限设定，推广越多挣得越多，积分可以兑换金币，抵扣券在本站消费，返佣还可以直接提现",
    "无效分享说明：你邀请一位好友下载本站，并未注册，不给予任何奖金，重复分享给同一个好友，或者你的其它手机，属于无效分享不给予任何奖励",
  ];

  final Rx<PromotionStatModel?> stat = Rx(null);

  final invites = <InviteModel>[].obs;
  final golds = <InviteModel>[].obs;

  // 动画配置
  static const Duration scrollDuration = Duration(seconds: 100); // 动画周期
  static const double scrollStep = 0.5; // 滚动步长

  late AnimationController _invitedsScrollController;
  late AnimationController _goldScrollController;
  final ScrollController invitedsScrollController = ScrollController();
  final ScrollController goldScrollController = ScrollController();

  Future fetchMyStatistics() async {
    final resp = await Api.fetchPromotionStat();
    stat.value = resp;
  }

  fetchInvitedList() async {
    final resp = await Api.fetchCarouselList();
    if (resp == null) {
      return;
    }

    invites.value = resp.inviteList ?? [];
    golds.value = resp.incomeList ?? [];
  }

  @override
  void onInit() {
    super.onInit();
    _invitedsScrollController = AnimationController(
      vsync: this,
      duration: scrollDuration,
    )..repeat();

    _goldScrollController = AnimationController(
      vsync: this,
      duration: scrollDuration,
    )..repeat();

    _invitedsScrollController.addListener(_scrollInviteds);
    _goldScrollController.addListener(_scrollGold);

    fetchInvitedList();
    fetchMyStatistics();
  }

  void _scrollInviteds() {
    if (invitedsScrollController.hasClients) {
      final maxScroll = invitedsScrollController.position.maxScrollExtent;
      final currentScroll = invitedsScrollController.offset;
      if (currentScroll >= maxScroll) {
        invitedsScrollController.jumpTo(0);
      } else {
        invitedsScrollController.jumpTo(currentScroll + scrollStep);
      }
    }
  }

  void _scrollGold() {
    if (goldScrollController.hasClients) {
      final maxScroll = goldScrollController.position.maxScrollExtent;
      final currentScroll = goldScrollController.offset;
      if (currentScroll >= maxScroll) {
        goldScrollController.jumpTo(0);
      } else {
        goldScrollController.jumpTo(currentScroll + scrollStep);
      }
    }
  }

  @override
  void onClose() {
    _invitedsScrollController.dispose();
    _goldScrollController.dispose();
    invitedsScrollController.dispose();
    goldScrollController.dispose();
    super.onClose();
  }
}
