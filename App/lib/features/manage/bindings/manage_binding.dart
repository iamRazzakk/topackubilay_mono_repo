import 'package:get/get.dart';

import '../controllers/manage_controller.dart';

/// Technician "Manage" bottom tab.
class ManageBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(
    () => ManageController(Get.find(), Get.find(), Get.find()),
    fenix: true,
  );
}
