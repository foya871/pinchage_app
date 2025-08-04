import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/components/diolog/dialog.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/home/home_ai_filter_histore_model.dart';

class RecordsController extends GetxController {
  final records = <HomeAIFliterHistoryModel>[].obs;
  final EasyRefreshController refreshController = EasyRefreshController();
  int page = 1;

  fetchHistoreList({required bool isRefresh}) async {
    if (isRefresh) page = 1;

    final resp = await Api.fetchAIFilterHistory(page: page, pageSize: 20);
    if (resp == null) {
      return;
    }

    page++;
    if (isRefresh) {
      records.value = resp;
    } else {
      records.addAll(resp);
    }
  }

  cleanHistory() async {
    final result = await Api.clearAIFilterHistory();
    if (result) {
      showToast("清除成功");
      records.value = [];
      page = 1;
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchHistoreList(isRefresh: true);
  }
}
