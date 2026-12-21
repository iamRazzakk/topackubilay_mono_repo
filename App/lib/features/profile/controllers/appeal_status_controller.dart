import 'package:get/get.dart';

import '../../../core/utils/paged_list.dart';
import '../../../data/models/review_models.dart';
import '../../../data/repositories/review_repository.dart';

/// My review appeals. No route arguments.
class AppealStatusController extends GetxController {
  final ReviewRepository _reviews = Get.find<ReviewRepository>();

  late final PagedList<AppealModel> appeals = PagedList(
    (page) => _reviews.myAppeals(page: page),
  );

  @override
  void onInit() {
    super.onInit();
    appeals.refresh();
  }
}
