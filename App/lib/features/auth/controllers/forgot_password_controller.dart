import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/utils/helpers.dart';
import '../../../data/repositories/auth_repository.dart';

/// Email → 6-digit code + new password.
class ForgotPasswordController extends GetxController {
  ForgotPasswordController(this._auth);

  final AuthRepository _auth;

  final emailFormKey = GlobalKey<FormState>();
  final resetFormKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final codeController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();
  final RxBool isSending = false.obs;
  final RxBool isResetting = false.obs;
  final RxInt resendIn = 0.obs;
  final RxMap<String, String> fieldErrors = <String, String>{}.obs;
  Timer? _timer;

  Future<void> sendCode({bool resend = false}) async {
    if (!resend && !(emailFormKey.currentState?.validate() ?? false)) return;
    Helpers.hideKeyboard();
    isSending.value = true;
    try {
      await _auth.forgotPassword(emailController.text.trim());
      _startCountdown();
      if (resend) {
        Helpers.showSuccess('A new code was sent to your email.');
      } else {
        Get.toNamed(Routes.OTP);
      }
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isSending.value = false;
    }
  }

  Future<void> resetPassword() async {
    fieldErrors.clear();
    if (!(resetFormKey.currentState?.validate() ?? false)) return;
    Helpers.hideKeyboard();
    isResetting.value = true;
    try {
      await _auth.resetPassword(
        email: emailController.text.trim(),
        code: codeController.text.trim(),
        newPassword: passwordController.text,
      );
      Get.offAllNamed(Routes.LOGIN);
      Helpers.showSuccess('Password updated. Sign in with your new password.');
    } on ApiException catch (error) {
      fieldErrors
        ..clear()
        ..addAll(error.fieldErrors);
      if (error.fieldErrors.isEmpty) Helpers.showApiError(error);
    } finally {
      isResetting.value = false;
    }
  }

  void _startCountdown() {
    _timer?.cancel();
    resendIn.value = 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      resendIn.value--;
      if (resendIn.value <= 0) timer.cancel();
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    emailController.dispose();
    codeController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.onClose();
  }
}
