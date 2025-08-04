import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../http/api/api.dart';
import '../../../../model/discovery/report_model.dart';

class TeaReportController extends GetxController {
  final PagingController<int, ReportModel> pagingController =
      PagingController<int, ReportModel>(firstPageKey: 1);

  @override
  void onReady() {
    super.onReady();
    pagingController.addPageRequestListener((pageKey) {
      getFeedbackList(pageKey);
    });
    getFeedbackList(1);
  }

  void getFeedbackList(int page) {
    Api.getFeedbackList(page: page, pageSize: 20).then((value) {
      if (value.length < 20) {
        pagingController.appendLastPage(value);
      } else {
        pagingController.appendPage(value, page + 1);
      }
    });
  }

  @override
  void onClose() {
    pagingController.dispose();
    super.onClose();
  }
}
