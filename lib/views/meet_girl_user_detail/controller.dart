import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/http/service/api_service.dart';
import 'package:pinchage_app/model/coupon_cell_model/coupon_cell_model.dart';
import 'package:pinchage_app/model/meet_feedback/meet_feedback.dart';
import 'package:pinchage_app/model/meet_user_detail_model/meet_user_detail_model.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/utils/utils.dart';

import 'player/player_controller.dart';
import 'widgets/arrange.dart';
import 'widgets/coupon_list.dart';
import 'widgets/reply_evaluate.dart';

class _CurrentPageApis {
  /// 获取用户详情
  static const String meetUserDetail = 'meet/user/dtl';

  /// 获取用户优惠券列表
  static const String couponList = 'meet/user/userCouponList';

  /// 解锁
  static const String unlock = 'meet/user/unlock';

  /// 点赞
  static const String like = 'meet/user/like';

  /// 取消点赞
  static const String likeCancel = 'meet/user/like/cancel';

  /// 预约
  static const String arrange = 'meet/user/reservation';

  /// 获取用户评价列表
  static const String meetFeedbackList = 'meet/user/feedback/getFeedbackList';

  /// 回复用户评价
  static const String meetFeedbackReply = 'meet/user/feedback/reply';
}

class MeetGirlUserDetailController extends GetxController {
  MeetGirlUserDetailController(
    this.meetUserId,
  )   : pageController = PageController(),
        pagingController =
            PagingController<int, MeetFeedbackModel>(firstPageKey: 1);

  EdgeInsets horizontalPadding = EdgeInsets.symmetric(horizontal: 15.w);

  final PageController pageController;

  final PagingController<int, MeetFeedbackModel> pagingController;

  final int meetUserId;

  final List<String> _releaseUserTypeTags = [
    '',
    AppImagePath.icons_ic_release_user_type1,
    AppImagePath.icons_ic_release_user_type2,
    AppImagePath.icons_ic_release_user_type3,
  ];

  final int randomOneVideoIdIsInt = DateTime.now().millisecondsSinceEpoch;

  final double aspectRatio = 400 / 335;

  final String couponListDialogTag = 'couponListDialogTag';

  final String arrangeDialogTag = 'arrangeDialogTag';

  final String replyEvaluateDialogTag = 'replyEvaluateDialogTag';

  final Rx<MeetUserDetailModel> meetUserDetail = MeetUserDetailModel().obs;

  final RxList<CouponCellModel> couponList = <CouponCellModel>[].obs;

  final RxInt currentPageIndex = 1.obs;

  String get releaseUserTypeTag =>
      _releaseUserTypeTags[meetUserDetail.value.releaseUserType ?? 0];

  double get aboutAspectRatioComputedHeight => Get.width / aspectRatio;

  String get fullScreenPageViewDialogTag =>
      'fullScreenPageViewDialogTag$meetUserId';

  String get playerControllerTag => Utils.generateUniqueString(
      (meetUserId + randomOneVideoIdIsInt).toString());

  // ：0-普通用户(茶友分享) 1-商家(91优选) 2-已认证用户(认证女郎) 3-城市代理(赔付专区)
  List<String> get tabNames => [
        '基本信息',
        '服务评价(${meetUserDetail.value.evalTimes ?? 0})',
      ];

  // 是否已经解锁
  bool get isUnlocked => meetUserDetail.value.unlock == true;

  // 普通用户发布约炮帖
  bool get isOrdinaryUserReleaseArrangeASex =>
      meetUserDetail.value.releaseUserType == 0 &&
      meetUserDetail.value.type == 1;

  // 是否是裸聊
  bool get isLuoLiao => meetUserDetail.value.type == 2;

  bool get isRenderRrivateMessageButton =>
      isUnlocked && isOrdinaryUserReleaseArrangeASex == false;

  // 是否可以下单
  /// 如果是裸聊直接只显示立即预约
  // String get unlockButtonText => isOrdinaryUserReleaseArrangeASex
  //     ? meetUserDetail.value.unlock == true
  //         ? "已解锁"
  //         : '${meetUserDetail.value.unlockGold}金币解锁'
  //     : isLuoLiao
  //         ? '立即预约'
  //         : '${meetUserDetail.value.unlockGold}金币预约';
  String get unlockButtonText {
    if (isOrdinaryUserReleaseArrangeASex) {
      return isUnlocked ? "已解锁" : '${meetUserDetail.value.unlockGold}金币解锁';
    }

    if (isLuoLiao) {
      return '立即预约';
    }

    return isUnlocked ? '已解锁' : '${meetUserDetail.value.unlockGold}金币解锁';
  }

  int get totalPageIndex {
    int total = 0;

    if (meetUserDetail.value.certVideo?.url != null) {
      total++;
    }

    total += meetUserDetail.value.bgImgs?.length ?? 0;

    return total;
  }

  bool _isUpdateFavoriteIng = false;

  bool _isSubmitIng = false;

  @override
  void onInit() {
    _initUserDetail();
    _initCouponList();
    // _initMeetFeedbackList();
    pageController.addListener(() {
      currentPageIndex.value = (pageController.page?.round() ?? 1) + 1;
    });
    pagingController.addPageRequestListener((pageKey) {
      _initMeetFeedbackList(pageKey);
    });
    super.onInit();
  }

  Future<List<MeetFeedbackModel>> fetchMeetFeedbackList(
      Map<String, dynamic> params) async {
    return await httpInstance.get(
        url: _CurrentPageApis.meetFeedbackList,
        queryMap: {...params, "meetUserId": meetUserId},
        complete: MeetFeedbackModel.fromJson);
  }

  void _initMeetFeedbackList(int pageKey) async {
    try {
      final result = await fetchMeetFeedbackList({
        "page": pageKey,
        "pageSize": 10,
      });
      if (result.length < 10) {
        pagingController.appendLastPage(result);
      } else {
        pagingController.appendPage(result, pageKey + 1);
      }
    } catch (e) {
      debugPrint('fetchMeetFeedbackList error: $e');
    }
  }

  void _initUserDetail() async {
    try {
      final result = await httpInstance.get(
          url: _CurrentPageApis.meetUserDetail,
          queryMap: {"meetUserId": meetUserId});

      meetUserDetail.value = MeetUserDetailModel.fromJson(result);

      // 在获取数据成功后，懒加载 PlayerController
      if (meetUserDetail.value.certVideo?.url != null &&
          !Get.isRegistered<PlayerController>(tag: playerControllerTag)) {
        Get.lazyPut(
          () => PlayerController(),
          fenix: true,
          tag: playerControllerTag,
        );
      }
    } catch (e) {
      debugPrint('getTeaStickersDetail error: $e');
    }
  }

  void _initCouponList() async {
    try {
      final result = await httpInstance.get(
          url: _CurrentPageApis.couponList, complete: CouponCellModel.fromJson);

      if (result.isNotEmpty) {
        couponList.value = result;
      }
    } catch (e) {
      debugPrint('getCouponList error: $e');
    }
  }

  void complaintAction() {
    if (meetUserDetail.value.unlock != true) {
      showToast('解锁资源后才可以投诉该帖哦！');
      return;
    }

    Get.toMeetComplaint(meetUserId: meetUserId, type: 1);
  }

  void favoriteAction() async {
    if (_isUpdateFavoriteIng) return;
    _isUpdateFavoriteIng = true;
    try {
      final url = meetUserDetail.value.favorites == true
          ? _CurrentPageApis.likeCancel
          : _CurrentPageApis.like;

      await httpInstance.post(url: url, body: {
        "meetUserId": meetUserId,
      });

      final newFavorites = !meetUserDetail.value.favorites!;

      meetUserDetail.value = meetUserDetail.value.copyWith(
        favorites: newFavorites,
      );
      showToast(newFavorites ? '收藏成功' : '取消收藏成功');
    } catch (e) {
      debugPrint('favorite error: $e');
    } finally {
      _isUpdateFavoriteIng = false;
    }
  }

  /// 页面 解锁或预约 按钮点击事件
  void handleUnlockOrArrangeAction() {
    if (_isSubmitIng || isUnlocked) return;
    // 先检查是预约还是解锁.
    // 如果是解锁,那么就检查是否有抵扣券,

    if (isOrdinaryUserReleaseArrangeASex) {
      _handleUnlockProcess();
      return;
    }
    if (meetUserDetail.value.type == 2) {
      _handleArrangeProcess();
    }

    if (meetUserDetail.value.type == 1) {
      _otherUnlock();
    }
  }

  void _otherUnlock() {
    if (couponList.isNotEmpty) {
      SmartDialog.show(
        builder: (context) => ChooseCoupon(
          couponList: [...couponList],
          onChooseCoupon: (coupon) {
            _realOtherUnlock(coupon);
          },
          onClose: () {
            SmartDialog.dismiss(tag: couponListDialogTag);
          },
        ),
        tag: couponListDialogTag,
        clickMaskDismiss: false,
        usePenetrate: false,
        alignment: Alignment.bottomCenter,
      );
      return;
    }
    _realOtherUnlock(null);
  }

  void _realOtherUnlock(CouponCellModel? coupon) async {
    if (_isSubmitIng) return;
    _isSubmitIng = true;

    Map<String, dynamic> body = {
      "meetUserId": meetUserId,

      /// 这个金额是无所谓的
      "amount": 10,
    };

    if (coupon != null) {
      SmartDialog.dismiss(tag: couponListDialogTag);
      body["couponId"] = coupon.id;
    }

    SmartDialog.showLoading(
        msg: '解锁中...',
        clickMaskDismiss: false,
        usePenetrate: false,
        alignment: Alignment.center);

    try {
      await httpInstance.post(url: _CurrentPageApis.arrange, body: body);
      SmartDialog.showToast('预约成功', displayTime: const Duration(seconds: 3));
      SmartDialog.dismiss(tag: arrangeDialogTag);
      _arrangeBody.clear();
    } catch (e) {
      debugPrint('arrange error: $e');
    } finally {
      SmartDialog.dismiss();
      _isSubmitIng = false;
      _initUserDetail();
      _initCouponList();
    }
  }

  void _handleUnlockProcess() {
    if (couponList.isNotEmpty) {
      SmartDialog.show(
        builder: (context) => ChooseCoupon(
          couponList: [...couponList],
          onChooseCoupon: (coupon) {
            _unlock(coupon);
          },
          onClose: () {
            SmartDialog.dismiss(tag: couponListDialogTag);
          },
        ),
        tag: couponListDialogTag,
        clickMaskDismiss: false,
        usePenetrate: false,
        alignment: Alignment.bottomCenter,
      );
      return;
    }
    _unlock(null);
  }

  void _unlock(CouponCellModel? coupon) async {
    _isSubmitIng = true;
    Map<String, dynamic> body = {
      "meetUserId": meetUserId,
    };
    if (coupon != null) {
      SmartDialog.dismiss(tag: couponListDialogTag);
      body["couponId"] = coupon.id;
    }

    try {
      SmartDialog.showLoading(
          msg: '解锁中...',
          clickMaskDismiss: false,
          usePenetrate: false,
          alignment: Alignment.center);
      await httpInstance.post(url: _CurrentPageApis.unlock, body: body);
      SmartDialog.dismiss();
      SmartDialog.showToast('解锁成功', displayTime: const Duration(seconds: 3));
    } catch (e) {
      SmartDialog.dismiss();

      debugPrint('unlock error: $e');
    } finally {
      _isSubmitIng = false;
      _initUserDetail();
      if (coupon != null) {
        SmartDialog.dismiss(tag: couponListDialogTag);
        _initCouponList();
      }
    }
  }

  final Map<String, dynamic> _arrangeBody = {};

  void _handleArrange(Map<String, dynamic> data) {
    _arrangeBody.addAll(data);

    if (couponList.isNotEmpty) {
      SmartDialog.show(
        builder: (context) => ChooseCoupon(
          couponList: [...couponList],
          onChooseCoupon: (coupon) {
            if (coupon != null) {
              _arrangeBody.addAll({"couponId": coupon.id});
            }
            _arrange();
            SmartDialog.dismiss(tag: couponListDialogTag);
          },
          onClose: () {
            SmartDialog.dismiss(tag: couponListDialogTag);
          },
        ),
        tag: couponListDialogTag,
        clickMaskDismiss: false,
        usePenetrate: false,
        alignment: Alignment.bottomCenter,
      );
      return;
    }
    _arrange();
  }

  void _handleArrangeProcess() {
    SmartDialog.show(
        builder: (context) => ArrangeWidget(
              timePrice: meetUserDetail.value.timePrice ?? {},
              extraItemPrice: meetUserDetail.value.extraItemPrice ?? {},
              onClose: () {
                SmartDialog.dismiss(tag: arrangeDialogTag);
                _arrangeBody.clear();
              },
              onArrange: _handleArrange,
            ),
        tag: arrangeDialogTag,
        clickMaskDismiss: false,
        usePenetrate: false,
        alignment: Alignment.bottomCenter);
  }

  void _arrange() async {
    if (_arrangeBody.isEmpty) return;

    _isSubmitIng = true;

    if (_arrangeBody.containsKey("meetUserId") == false) {
      _arrangeBody.addAll({"meetUserId": meetUserId});
    }

    _arrangeBody.addAll({"amount": 10});

    SmartDialog.showLoading(
        msg: '预约中...',
        clickMaskDismiss: false,
        usePenetrate: false,
        alignment: Alignment.center);

    try {
      await httpInstance.post(
          url: _CurrentPageApis.arrange, body: _arrangeBody);
      SmartDialog.showToast('预约成功', displayTime: const Duration(seconds: 3));
      SmartDialog.dismiss(tag: arrangeDialogTag);
      _arrangeBody.clear();
    } catch (e) {
      debugPrint('arrange error: $e');
    } finally {
      SmartDialog.dismiss();
      _isSubmitIng = false;
      _initUserDetail();
      _initCouponList();
    }
  }

  void showReplyEvaluateDialog(String replyName, String topId) {
    SmartDialog.show(
      builder: (context) => ReplyEvaluateWidget(
        meetUserId: meetUserId,
        replyName: replyName,
        topId: topId,
      ),
      tag: replyEvaluateDialogTag,
      clickMaskDismiss: true,
      // clickMaskDismiss: false,
      usePenetrate: false,
      alignment: Alignment.bottomCenter,
    );
  }

  bool _isSubmitReplyEvaluateIng = false;

  void submitReplyEvaluate(String info, String topId) async {
    if (_isSubmitReplyEvaluateIng) return;
    _isSubmitReplyEvaluateIng = true;

    if (info.isEmpty) {
      showToast('请输入回复内容');
      return;
    }

    if (info.length > 200) {
      showToast('回复内容不能超过200个字');
      return;
    }

    SmartDialog.showLoading(
        msg: '发布中...',
        clickMaskDismiss: false,
        usePenetrate: false,
        alignment: Alignment.center);

    SmartDialog.dismiss(tag: replyEvaluateDialogTag);

    try {
      await httpInstance.post(url: _CurrentPageApis.meetFeedbackReply, body: {
        "info": info,
        "topId": topId,
      });
      SmartDialog.dismiss();
      showToast('发布成功');
    } catch (e) {
      debugPrint('submitReplyEvaluate error: $e');
    } finally {
      SmartDialog.dismiss();
      _isSubmitReplyEvaluateIng = false;
    }
  }

  void jump2MessagePage() {
    if (meetUserDetail.value.releaseUser?.releaseUserId == null) {
      showToast('获取用户ID失败');
      return;
    }
    Get.toMessageDetail(
        conversationId: meetUserDetail.value.releaseUser!.releaseUserId!,
        meetingId: meetUserDetail.value.meetUserId.toString());
  }
}
