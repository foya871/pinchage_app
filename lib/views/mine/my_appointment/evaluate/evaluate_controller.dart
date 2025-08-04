/*
 * @Author: wdz
 * @Date: 2025-05-22 19:28:31
 * @LastEditTime: 2025-05-30 21:40:14
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /pinchage_app/lib/views/mine/my_appointment/evaluate/evaluate_controller.dart
 */
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/http/api/api.dart';

class EvaluateController extends GetxController {
  late int? meetUserId;
  late String tradeNo;

  final appearanceLevel = 0.0.obs;
  final serveLevel = 0.0.obs;

  final info = ''.obs;
  final imagePaths = <String>[].obs;

  final uploading = false.obs;
  networkForAddFeedback() async {
    if (uploading.value) {
      showToast("请耐心等待媒体上传完成！");
      return;
    }
    final result = await Api.addFeedback(
      info: info.value,
      appearanceLevel: appearanceLevel.value.toInt(),
      tradeNo: tradeNo,
      serveLevel: serveLevel.value.toInt(),
      feedbackImg: imagePaths,
      meetUserId: meetUserId,
    );
    if (result) Get.back();
  }

  @override
  void onInit() {
    super.onInit();
    final Map<String, dynamic> arguments = Get.arguments;
    meetUserId = arguments["meetUserId"];
    tradeNo = arguments["tradeNo"];
  }
}
