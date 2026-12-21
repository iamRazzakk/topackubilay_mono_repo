import 'package:get/get.dart';

import '../../../data/models/artisan_models.dart';

/// Route OLD_PROJECT_DETAILS.
/// Arguments: {'project': ArtisanProject}.
class OldProjectDetailsController extends GetxController {
  ArtisanProject? project;

  /// Index of the photo shown in the gallery.
  final RxInt photoIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is Map && args['project'] is ArtisanProject) {
      project = args['project'] as ArtisanProject;
    }
  }
}
