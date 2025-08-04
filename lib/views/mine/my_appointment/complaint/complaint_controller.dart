import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';

class ComplaintController extends GetxController {
  late int meetUserId;
  late int type;
  late String? tradeNo;

  final reasons = ComplaintReason.values;
  final Rx<ComplaintReason> reason = Rx(ComplaintReason.contactInvalid);

  final info = ''.obs;
  final imagePaths = <String>[].obs;

  networkForAddComplaint() async {
    final result = await Api.addComplaint(
      meetUserId: meetUserId,
      reason: reason.value.apiValue,
      type: type,
      feedbackImg: imagePaths,
      info: info.value,
      tradeNo: tradeNo,
    );
    if (result) Get.back();
  }

  @override
  void onInit() {
    super.onInit();
    final Map<String, dynamic> arguments = Get.arguments;
    meetUserId = arguments["meetUserId"];
    type = arguments["type"];
    tradeNo = arguments["tradeNo"];
  }
}

enum ComplaintReason {
  contactInvalid,
  photoNotMatch,
  depositFraud,
  other,
}

extension ComplaintReasonExtension on ComplaintReason {
  String get desc {
    switch (this) {
      case ComplaintReason.contactInvalid:
        return "联系方式无效";
      case ComplaintReason.photoNotMatch:
        return "真人与照片不符";
      case ComplaintReason.depositFraud:
        return "骗路费/定金";
      case ComplaintReason.other:
        return "其他原因";
    }
  }

  int get apiValue {
    switch (this) {
      case ComplaintReason.contactInvalid:
        return 1;
      case ComplaintReason.photoNotMatch:
        return 2;
      case ComplaintReason.depositFraud:
        return 3;
      case ComplaintReason.other:
        return 4;
    }
  }
}
