import 'package:get/get.dart';
import 'package:screenshot/screenshot.dart';

import '../../../http/api/api.dart';
import '../../../model/mine/share_link_model.dart';
import '../../../services/user_service.dart';
import '../../utils/logger.dart';

class SharePageController extends GetxController {
  final userService = Get.find<UserService>();

  ScreenshotController screenshotController = ScreenshotController();

  var inviteCode = ''.obs;
  var shareUrl = ''.obs;
  var inviteUserNum = 0.obs;

  @override
  void onInit() {
    super.onInit();
    inviteCode.value = userService.user.inviteCode ?? "";
    inviteUserNum.value = userService.user.inviteUserNum ?? 0;
    _getSharedLink();
  }

  Future _getSharedLink() async {
    final result = await Api.getShareLink();
    logger.d(result);
    if (result is ShareRespModel) {
      shareUrl.value = result.url ?? '';
    }
  }
}
