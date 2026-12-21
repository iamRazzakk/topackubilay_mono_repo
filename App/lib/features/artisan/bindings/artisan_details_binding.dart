import 'package:get/get.dart';

import '../controllers/artisan_details_controller.dart';

class ArtisanDetailsBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(ArtisanDetailsController.new);
}
