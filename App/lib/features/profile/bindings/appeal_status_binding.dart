import 'package:get/get.dart';

import '../controllers/appeal_status_controller.dart';

class AppealStatusBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => AppealStatusController());
}
