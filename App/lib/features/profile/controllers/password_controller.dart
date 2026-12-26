import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/storage_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/validators.dart';
import '../../../data/repositories/auth_repository.dart';

/// Change password.
/// Arguments (optional Map): `forced` (bool) — the user signed in with a temporary
/// password and must change it before using the app.
class PasswordController extends GetxController {
  final AuthRepository _auth = Get.find<AuthRepository>();
  final StorageService _storage = Get.find<StorageService>();
  final SessionService _session = Get.find<SessionService>();

  final formKey = GlobalKey<FormState>();
  final currentController = TextEditingController();
  final newController = TextEditingController();
  final confirmController = TextEditingController();

  final RxBool isSaving = false.obs;
  final RxMap<String, String> fieldErrors = <String, String>{}.obs;
  bool forced = false;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    forced = args is Map && args['forced'] == true;
  }

  String? validateCurrentPassword(String? value) =>
      (value == null || value.trim().isEmpty)
      ? l10n.profileCurrentPasswordRequired
      : null;

  String? validatePassword(String? value) {
    final error = Validators.password(value);
    if (error != null) return error;
    if (value == currentController.text) {
      return l10n.profilePasswordSameAsCurrent;
    }
    return null;
  }

  String? validateConfirmPassword(String? value) =>
      Validators.confirmPassword(value, newController.text);

  Future<void> submit() async {
    Helpers.hideKeyboard();
    fieldErrors.clear();
    if (!formKey.currentState!.validate()) return;
    isSaving.value = true;
    try {
      final session = await _auth.changePassword(
        currentPassword: currentController.text,
        newPassword: newController.text,
      );
      await _storage.saveTokens(
        accessToken: session.token,
        refreshToken: session.refreshToken,
      );
      await _session.updateUser(session.user);
      Get.back();
      Helpers.showSuccess(l10n.profilePasswordChanged);
    } on ApiException catch (error) {
      if (error.fieldErrors.isNotEmpty) {
        fieldErrors
          ..clear()
          ..addAll(error.fieldErrors);
      }
      Helpers.showApiError(error);
    } finally {
      isSaving.value = false;
    }
  }

  @override
  void onClose() {
    currentController.dispose();
    newController.dispose();
    confirmController.dispose();
    super.onClose();
  }
}
