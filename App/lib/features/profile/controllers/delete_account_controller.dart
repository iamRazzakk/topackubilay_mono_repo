import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/session_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/repositories/profile_repository.dart';

/// Permanently delete the account. No route arguments.
class DeleteAccountController extends GetxController {
  static const confirmWord = 'DELETE';

  final ProfileRepository _profile = Get.find<ProfileRepository>();
  final SessionService _session = Get.find<SessionService>();

  final confirmController = TextEditingController();
  final RxBool isConfirmed = false.obs;
  final RxBool isDeleting = false.obs;

  void onConfirmChanged(String value) =>
      isConfirmed.value = value.trim() == confirmWord;

  Future<void> deleteAccount() async {
    if (!isConfirmed.value) return;
    Helpers.hideKeyboard();
    final confirmed = await showConfirmDialog(
      title: l10n.profileDeleteDialogTitle,
      message: l10n.profileDeleteDialogMessage,
      confirmLabel: l10n.profileDeleteConfirmButton,
      cancelLabel: l10n.commonCancel,
      destructive: true,
    );
    if (!confirmed) return;
    isDeleting.value = true;
    try {
      await _profile.deleteAccount();
      await _session.clear();
      Get.offAllNamed(Routes.LOGIN);
      Helpers.showSuccess(l10n.profileDeleteSuccess);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isDeleting.value = false;
    }
  }

  @override
  void onClose() {
    confirmController.dispose();
    super.onClose();
  }
}
