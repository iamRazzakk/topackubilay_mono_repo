import 'package:get/get.dart';

import '../controllers/artisan_list_controller.dart';

class ArtisanBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(ArtisanListController.new);
}
