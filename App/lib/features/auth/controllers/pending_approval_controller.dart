import 'package:get/get.dart';

import '../../../app/routes/auth_flow.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/session_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/repositories/technician_repository.dart';

/// Technician waiting for admin approval.
class PendingApprovalController extends GetxController {
  PendingApprovalController(this._session, this._profile, this._technicians);

  final SessionService _session;
  final ProfileRepository _profile;
  final TechnicianRepository _technicians;

  final RxBool isChecking = false.obs;
  final RxnString rejectionReason = RxnString();

  UserModel? get user => _session.currentUser.value;
  bool get isRejected => user?.status == UserStatus.rejected;

  @override
  void onReady() {
    super.onReady();
    _loadReason();
  }

  Future<void> _loadReason() async {
    try {
      rejectionReason.value = (await _technicians.me()).profile.rejectionReason;
    } catch (_) {}
  }

  Future<void> checkStatus() async {
    isChecking.value = true;
    try {
      final fresh = await _profile.fetch();
      await _session.updateUser(fresh);
      if (!fresh.isPendingTechnician) {
        AuthFlow.goHome(fresh);
        Helpers.showSuccess(l10n.authAccountApproved);
      } else {
        Helpers.showInfo(
          fresh.status == UserStatus.rejected
              ? l10n.authApplicationRejectedInfo
              : l10n.authStillUnderReview,
        );
        _loadReason();
      }
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isChecking.value = false;
    }
  }

  Future<void> logout() => AuthFlow.logout();
}
