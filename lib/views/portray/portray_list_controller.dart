import 'package:get/get.dart';

import '../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../http/api/api.dart';
import '../../model/picture_cell_model/picture_cell_model.dart';
import '../../model/picture_detail_model/picture_detail_model.dart';

class PortrayListController
    extends BaseRefreshSimpleController<PictureCellModel> {
  final _pageSize = 20;

  @override
  Future<List<PictureCellModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return getRequestResult(page: page);
  }

  @override
  bool noMoreChecker(List<PictureCellModel> resp) {
    return resp.length < _pageSize;
  }

  Future<List<PictureCellModel>?> getRequestResult({
    required int page,
  }) async {
    //预留几个参数，等待对接时用
    return Api.fetchPortrayList(page: page);
  }
}
