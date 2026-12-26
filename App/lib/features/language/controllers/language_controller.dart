import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../data/repositories/profile_repository.dart';

/// Language picker: first launch (→ login) or from the profile (`{'fromProfile': true}` → back).
/// Tapping a language switches the app at once; leaving without saving restores the saved one.
class LanguageController extends GetxController {
  LanguageController(this._storage, {Future<void> Function(String code)? applyLanguage})
      : _applyLanguage = applyLanguage ?? AppLanguage.apply;

  final StorageService _storage;

  /// Switches the running app's language (rebuilds the app; injectable for tests).
  final Future<void> Function(String code) _applyLanguage;
  late final RxString selected = _storage.languageCode.obs;
  final RxBool isSaving = false.obs;
  bool _saved = false;

  bool get fromProfile {
    final arguments = Get.arguments;
    return arguments is Map && arguments['fromProfile'] == true;
  }

  void select(String code) {
    selected.value = code;
    _applyLanguage(code);
  }

  Future<void> next() async {
    isSaving.value = true;
    try {
      await _storage.saveLanguage(selected.value);
      _saved = true;
      if (!fromProfile) {
        Get.offAllNamed(Routes.LOGIN);
        return;
      }
      await _saveOnAccount(selected.value);
      Get.back<void>();
      Helpers.showSuccess(l10n.languageSaved);
    } finally {
      isSaving.value = false;
    }
  }

  /// The account keeps the language too (server messages, other devices). Not critical.
  Future<void> _saveOnAccount(String code) async {
    if (!Get.isRegistered<SessionService>() || !Get.find<SessionService>().isLoggedIn) return;
    if (!Get.isRegistered<ProfileRepository>()) return;
    try {
      final user = await Get.find<ProfileRepository>().update(language: code);
      Get.find<SessionService>().currentUser.value = user;
    } on ApiException {
      // Saved on the phone; the account syncs next time.
    }
  }

  @override
  void onClose() {
    if (!_saved && selected.value != _storage.languageCode) _applyLanguage(_storage.languageCode);
    super.onClose();
  }
}
