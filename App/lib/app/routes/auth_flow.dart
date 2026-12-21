import 'package:get/get.dart';

import '../../core/services/push_service.dart';
import '../../core/services/session_service.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';
import 'app_routes.dart';

/// Where a signed-in user lands, and sign-out.
class AuthFlow {
  AuthFlow._();

  static void goHome(UserModel user) {
    if (user.isPendingTechnician) {
      Get.offAllNamed(Routes.PENDING_APPROVAL);
      return;
    }
    Get.offAllNamed(Routes.MAIN);
    if (user.mustChangePassword) Get.toNamed(Routes.PASSWORD_MANAGE, arguments: {'forced': true});
  }

  static Future<void> logout() async {
    try {
      await Get.find<PushService>().unregisterDevice();
      await Get.find<AuthRepository>().logout();
    } catch (_) {
      // Signing out locally is what matters.
    }
    await Get.find<SessionService>().clear();
    Get.offAllNamed(Routes.LOGIN);
  }
}
