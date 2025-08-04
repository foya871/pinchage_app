import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/promotion/user_acc_tran_model.dart';

class GoldRecordsController extends GetxController {
  final EasyRefreshController refreshController = EasyRefreshController();

  int page = 1;

  final data = <UserAccTranModel>[].obs;

  fetchTranList({required bool isRefresh}) async {
    if (isRefresh) page = 1;
    final resp = await Api.fetchUserAccTranList(
      currencyType: 2,
      mark: 1,
      page: page,
      pageSize: 50,
    );
    if (resp == null) return;
    page++;
    if (isRefresh) {
      data.value = resp;
    } else {
      data.addAll(resp);
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchTranList(isRefresh: true);
  }
}
