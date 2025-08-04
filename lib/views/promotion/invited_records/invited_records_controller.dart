import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/promotion/promotion_stat_model.dart';

class InvitedRecordsController extends GetxController {
  final Rx<PromotionStatModel?> stat = Rx(null);

  Future fetchMyStatistics() async {
    final resp = await Api.fetchPromotionStat();
    stat.value = resp;
  }

  @override
  void onInit() {
    super.onInit();
    fetchMyStatistics();
  }
}
