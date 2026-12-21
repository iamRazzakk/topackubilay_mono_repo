import 'package:get/get.dart';

import '../controllers/task_evidence_submit_controller.dart';

/// Route TECHNICIAN_EVIDENCE.
class TaskEvidenceSubmitBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(
    () => TaskEvidenceSubmitController(Get.find(), Get.find(), Get.find()),
  );
}
