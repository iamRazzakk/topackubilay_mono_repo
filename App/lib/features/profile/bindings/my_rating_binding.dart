import 'package:get/get.dart';

import '../controllers/my_rating_controller.dart';

class MyRatingBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(() => MyRatingController());
}
