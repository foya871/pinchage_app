import 'package:get/get.dart';
import 'package:pinchage_app/views/mine/login/login_register_controller.dart';

class LoginRegisterPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginRegisterController());
  }
}
