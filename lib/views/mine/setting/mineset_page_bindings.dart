import 'package:get/get.dart';
import 'package:pinchage_app/views/mine/setting/mine_setting_controller.dart';

class MineSetPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => MineSettingController());
  }
}
