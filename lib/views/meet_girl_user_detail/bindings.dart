import 'package:get/get.dart';
import 'package:pinchage_app/utils/utils.dart';

import 'controller.dart';
// import 'player/player_controller.dart';

class MeetGirlUserDetailBinding extends Bindings {
  @override
  void dependencies() {
    int meetUserId = Get.arguments['meetUserId'];

    Get.lazyPut(
      () => MeetGirlUserDetailController(meetUserId),
      tag: Utils.generateUniqueString(meetUserId.toString()),
    );
  }
}
