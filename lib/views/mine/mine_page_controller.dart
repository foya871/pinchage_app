import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/generate/app_image_path.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/routes/routes.dart';
import 'package:pinchage_app/services/notice_service.dart';
import 'package:pinchage_app/utils/ad_jump.dart';
import 'package:pinchage_app/utils/app_utils.dart';
import 'package:tuple/tuple.dart';

import '../../http/service/api_service.dart';
import '../../model/community/activity_list_page_model.dart';
import '../../services/user_service.dart';

class MinePageController extends GetxController {
  final userService = Get.find<UserService>();
  final noticeService = Get.find<NoticeService>();
  var isFirstShow = false.obs;
  List<Tuple2> list1 = [];
  List<Tuple2> list2 = [];

  String appUrl = "";

  ///是否有活动
  RxList<ActivityListPageModel> activityList = <ActivityListPageModel>[].obs;
  var hasActivity = false.obs;

  ///活动列表
  void _fetchActivityList() async {
    final result = await httpInstance.get(
        url: 'activity/getHistoryActivityList',
        queryMap: {'page': 1, 'pageSize': 30},
        complete: ActivityListPageModel.fromJson);
    if (result != null && result is List<ActivityListPageModel>) {
      activityList.value = result;
      hasActivity.value = result.isNotEmpty;
    }
  }

  @override
  void onInit() {
    initViewData();
    _fetchActivityList();
    super.onInit();
    getAppUrl();
    if (GetPlatform.isAndroid) {
      if (!isFirstShow.value &&
          (userService.user.account != null &&
              userService.user.account!.isNotEmpty)) {
        isFirstShow.value == true;
      }
    }
    Get.find<UserService>().updateAll();
  }

  void initViewData() {
    list2.add(const Tuple2(AppImagePath.mine_my_icon1, '经纪人认证'));
    list2.add(const Tuple2(AppImagePath.mine_my_icon2, '我的解锁'));
    list2.add(const Tuple2(AppImagePath.mine_my_icon3, '我的预约'));
    list2.add(const Tuple2(AppImagePath.mine_my_icon3, '我的发布'));
    list2.add(const Tuple2(AppImagePath.mine_my_icon4, '账号凭证'));
    list2.add(const Tuple2(AppImagePath.mine_my_icon5, '积分明细'));
    list2.add(const Tuple2(AppImagePath.mine_my_icon6, '官方明细'));

    list2.add(const Tuple2(AppImagePath.mine_my_icon7, '联系客服'));
    update(["mineList"]);
  }

  onClick(String title) {
    Get.log("========> 点击  $title");

    switch (title) {
      case "积分明细":
        Get.toNamed(Routes.pointsDetailPage);
        break;
      case "编辑资料":
        Get.toNamed(Routes.edituserinfo);
        break;
      case "活动中心":
        Get.toNamed(Routes.mine_my_activity_page);
        break;

      case "经纪人认证":
        Get.toCertifition(type: 1);
        break;
      case "官方明细":
        Get.toNamed(Routes.minegroup);
        break;
      case "我的解锁":
        Get.toNamed(Routes.mine_my_unlock_page, parameters: {'title': "我的解锁"});
        break;
      case "我的发布":
        Get.toNamed(Routes.mine_my_publish_page, parameters: {'title': "我的发布"});
        break;

      case "收藏":
        Get.toNamed(Routes.mine_collect_page, parameters: {'title': "我的解锁"});
        break;

      case "发布":
        Get.toNamed(Routes.minePublish, parameters: {'title': "发布"});
        break;
      case "粉丝":
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "粉丝"});
        break;

      case "关注":
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "关注"});
        break;
      case '消息中心':
        Get.toNamed(Routes.mineMessageCenter);
        break;
      case '联系客服':
        kOnLineService();
        break;
      case '设置':
        Get.toNamed(Routes.mineSetting);
        break;
      case '复制':
        AppUtils.copyToClipboard((userService.user.userId ?? 0).toString());
        break;
      case 'VIP':
        Get.toVip();
        break;
      case '充值':
        Get.toWallet();
        break;
      case '分享':
        Get.toShare();
        break;
      case 'AI':
        Get.toNamed(Routes.aiHome);
        break;
      case '我的收藏':
        Get.toNamed(Routes.mineFavorites);
        break;
      case '历史记录':
        Get.toNamed(Routes.mineHistory);
        break;
      case '我的购买':
        Get.toNamed(Routes.minePurchase);
        break;
      case '我的关注':
        Get.toNamed(Routes.mineFollow);
        break;
      case '我的点赞':
        break;
      case '领取兑换':
        break;
      case '加群开车':
        break;
      case '账号凭证':
        Get.toNamed(Routes.mineEarnBysharing);
        break;
      case '应用中心':
        if (appUrl.isEmpty) {
          showToast("暂无精品应用");
        } else {
          jumpExternalAddress(appUrl, null);
        }
        break;
      case '我的预约':
        Get.toNamed(Routes.myAppointment);
      default:
        break;
    }
  }

  getAppUrl() {
    Api.getRecommendH5Url().then((response) {
      if (response.isNotEmpty) {
        appUrl = response;
      }
    });
  }
}
