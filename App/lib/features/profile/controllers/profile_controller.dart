import 'package:get/get.dart';

import '../../../app/routes/auth_flow.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/session_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/profile_repository.dart';

/// Profile bottom tab (every role). No route arguments.
class ProfileController extends GetxController {
  final SessionService session = Get.find<SessionService>();
  final ProfileRepository _profile = Get.find<ProfileRepository>();

  final RxBool isLoggingOut = false.obs;

  UserModel? get user => session.currentUser.value;

  Future<void> refreshProfile() async {
    try {
      await session.updateUser(await _profile.fetch());
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    }
  }

  Future<void> logout() async {
    final confirmed = await showConfirmDialog(
      title: l10n.profileLogOut,
      message: l10n.profileLogOutConfirm,
      confirmLabel: l10n.profileLogOut,
      cancelLabel: l10n.commonCancel,
      destructive: true,
    );
    if (!confirmed) return;
    isLoggingOut.value = true;
    try {
      await AuthFlow.logout();
    } finally {
      isLoggingOut.value = false;
    }
  }
}
