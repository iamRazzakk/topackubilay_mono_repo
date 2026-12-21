import 'package:get/get.dart';

import '../controllers/task_evidence_controller.dart';

class TaskEvidenceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TaskEvidenceController>(TaskEvidenceController.new);
  }
}
