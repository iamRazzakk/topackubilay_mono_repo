import 'package:get/get.dart';

import '../../../core/utils/view_state.dart';
import '../../../data/repositories/catalog_repository.dart';

/// Privacy policy text (works signed out). No route arguments.
class PrivacyController extends GetxController {
  final CatalogRepository _catalog = Get.find<CatalogRepository>();

  final ViewState state = ViewState();
  final RxString text = ''.obs;
  final Rxn<DateTime> updatedAt = Rxn<DateTime>();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load({bool refresh = false}) => state.run(() async {
        final content = await _catalog.content('privacy');
        text.value = content.plainText;
        updatedAt.value = content.updatedAt;
        return text.value.isEmpty;
      }, silent: refresh);
}
