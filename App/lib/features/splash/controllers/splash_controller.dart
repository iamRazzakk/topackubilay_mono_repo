import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/routes/auth_flow.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/storage_service.dart';
import '../../../data/repositories/profile_repository.dart';

/// Restores the session, then: first launch → Language; signed in → home; else → Login.
class SplashController extends GetxController {
  SplashController(this._storage, this._session, this._profile);

  final StorageService _storage;
  final SessionService _session;
  final ProfileRepository _profile;

  @override
  void onReady() {
    super.onReady();
    _route();
  }

  Future<void> _route() async {
    final minimumSplash = Future<void>.delayed(
      const Duration(milliseconds: 1200),
    );
    _session.resume();
    String? target;
    if (!_storage.languageSelected) {
      target = Routes.LANGUAGE;
    } else if (_session.isLoggedIn) {
      try {
        await _session.updateUser(await _profile.fetch());
      } on ApiException catch (error) {
        // Offline: keep the cached user. Rejected session: the interceptor already signed out.
        if (!error.isNetwork) target = Routes.LOGIN;
      }
    } else {
      target = Routes.LOGIN;
    }
    await minimumSplash;
    if (target == null && _session.isLoggedIn) {
      AuthFlow.goHome(_session.currentUser.value!);
    } else {
      if (target == Routes.LOGIN) await _session.clear();
      Get.offAllNamed(target ?? Routes.LOGIN);
    }
  }
}
