import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

/// `Get.put`, not `lazyPut`: SplashView never reads its controller, and a lazy
/// controller would never be created, leaving the app stuck on the splash screen.
class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SplashController(Get.find(), Get.find(), Get.find()));
  }
}
