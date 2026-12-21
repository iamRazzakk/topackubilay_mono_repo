import 'package:get/get.dart';

import '../controllers/opportunities_controller.dart';

class OpportunitiesBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(OpportunitiesController.new, fenix: true);
}
