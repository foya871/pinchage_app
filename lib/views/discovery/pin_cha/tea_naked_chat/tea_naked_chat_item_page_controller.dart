import 'package:get/get.dart';
import 'package:pinchage_app/http/api/api.dart';
import 'package:pinchage_app/model/community/meet_user_model.dart';

import '../../../../components/base_refresh/base_refresh_simple_controller.dart';

const _pageSize = 20;
const _useObs = true;

class TeaNakedChatItemPageController
    extends BaseRefreshSimpleController<MeetUserModel> {
  final String classifyId;
  final String classifyTitle;
  RxInt tabIndex = 0.obs;
  TeaNakedChatItemPageController({
    required this.classifyId,
    required this.classifyTitle,
  });
  @override
  bool get useObs => _useObs;

  @override
  Future<List<MeetUserModel>?> dataFetcher(int page,
      {required bool isRefresh}) async {
    Map<String, dynamic> param = {
      'page': page,
      'pageSize': _pageSize,
      'type': 2,
    };
    int sortType = 0;
    if (classifyId == "0") {
      sortType = 1;
    } else if (classifyId == '1') {
      sortType = 0;
    }
    var res = await Api.fetchMeetUserList(
        page: page,
        pageSize: _pageSize,
        type: 2,
        sortType: sortType,
        meetUserType:
            classifyId == "0" || classifyId == "1" ? null : classifyTitle);
    if (res != null) {
      return res;
    }
    return null;
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}
