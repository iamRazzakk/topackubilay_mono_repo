import 'package:get/get.dart';

import '../controllers/asset_form_controller.dart';

class AssetFormBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AssetFormController>(AssetFormController.new);
  }
}
