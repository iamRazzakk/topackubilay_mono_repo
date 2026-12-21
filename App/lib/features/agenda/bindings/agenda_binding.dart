import 'package:get/get.dart';

import '../controllers/agenda_controller.dart';

/// Planner / assigned deployment bottom tab (technicians and employees).
class AgendaBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(
    () => AgendaController(Get.find(), Get.find(), Get.find(), Get.find()),
    fenix: true,
  );
}
