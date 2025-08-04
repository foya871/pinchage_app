import 'package:get/get.dart';
import 'package:pinchage_app/views/mine/edit_userinfo/controller/edit_userinfo_controller.dart';

class EditUserInfoPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EditUserInfoController());
  }
}
