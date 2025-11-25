import 'package:get/get.dart';

import '../logic/login_controller.dart';
import '../data/login_repository.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginRepository());
    Get.lazyPut(() => LoginController(Get.find()));
  }
}
