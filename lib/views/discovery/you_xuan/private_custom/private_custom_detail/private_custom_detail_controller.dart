import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/easy_toast.dart';

import '../../../../../components/diolog/dialog.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../http/api/api.dart';
import '../../../../../model/discovery/private_custom_model.dart';
import '../../../../../routes/routes.dart';
import '../../../../../services/user_service.dart';

class PrivateCustomDetailController extends GetxController {
  int privateId = 0;
  PrivateCustomModel? privateCustomDetail;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments['privateId'] != null) {
      privateId = Get.arguments['privateId'];
    } else {
      EasyToast.show('参数错误');
      Get.back();
      return;
    }
  }

  @override
  void onReady() {
    super.onReady();
    getPrivateCustomDetail();
  }

  void getPrivateCustomDetail() {
    Api.getPrivateCustomDetail(privateId: privateId).then((value) {
      if (value != null) {
        privateCustomDetail = value;
        update();
      } else {
        EasyToast.show('获取私人定制详情失败');
        Get.back();
      }
    });
  }

  void grabOrder() {
    if (Get.find<UserService>().user.broker! != 1) {
      showAlertDialog(
        Get.context!,
        title: "提示",
        message: '您未入驻认证，不支持该接单功能',
        leftText: '取消',
        rightText: "经纪人认证",
        backgroundImage: AppImagePath.app_default_dialog_bg,
        onRightButton: () => Get.toVip(),
      );
      return;
    }
    SmartDialog.showLoading(msg: '抢单中...');
    Api.privateGrabOrder(privateId: privateId).then((value) {
      SmartDialog.dismiss();
      if (value['result'] == true) {
        EasyToast.show('抢单成功');
        getPrivateCustomDetail();
      } else {
        if (value['code'] == 1040) {
          showAlertDialog(
            Get.context!,
            title: "提示",
            message: '您当前已进行接单中，如想获取新单\n请取消或完成当前接单',
            isSingleButton: true,
            rightText: '去取消',
            backgroundImage: AppImagePath.app_default_dialog_bg,
            onRightButton: () => Get.toNamed(Routes.privateCustomMyOrders),
          );
        }
      }
    });
  }
}
