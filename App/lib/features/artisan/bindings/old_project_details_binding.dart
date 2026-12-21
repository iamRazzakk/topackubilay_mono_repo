import 'package:get/get.dart';

import '../controllers/old_project_details_controller.dart';

class OldProjectDetailsBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(OldProjectDetailsController.new);
}
