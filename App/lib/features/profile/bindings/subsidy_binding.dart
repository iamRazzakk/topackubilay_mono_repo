import 'package:get/get.dart';

import '../controllers/subsidy_controller.dart';

class SubsidyBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => SubsidyController());
}
