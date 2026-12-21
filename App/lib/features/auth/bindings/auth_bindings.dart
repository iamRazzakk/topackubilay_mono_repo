import 'package:get/get.dart';

import '../controllers/forgot_password_controller.dart';
import '../controllers/login_controller.dart';
import '../controllers/pending_approval_controller.dart';
import '../controllers/register_controller.dart';

/// Choose role, login, register.
class AuthBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => LoginController(Get.find(), Get.find(), Get.find()),
      fenix: true,
    );
    Get.lazyPut(
      () => RegisterController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}

/// Forgot password + OTP share one controller (the email carries over).
class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() =>
      Get.lazyPut(() => ForgotPasswordController(Get.find()), fenix: true);
}

class PendingApprovalBinding extends Bindings {
  @override
  void dependencies() => Get.lazyPut(
    () => PendingApprovalController(Get.find(), Get.find(), Get.find()),
  );
}
