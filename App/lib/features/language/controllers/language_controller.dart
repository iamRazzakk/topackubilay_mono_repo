import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/services/storage_service.dart';

/// First launch: pick one of the supported languages.
class LanguageController extends GetxController {
  LanguageController(this._storage);

  final StorageService _storage;
  late final RxString selected = _storage.languageCode.obs;

  void select(String code) => selected.value = code;

  Future<void> next() async {
    await _storage.saveLanguage(selected.value);
    Get.offAllNamed(Routes.LOGIN);
  }
}
