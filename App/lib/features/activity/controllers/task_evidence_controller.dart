import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/api_response.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/view_state.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/job_model.dart';
import '../../../data/repositories/job_repository.dart';

/// Customer reviews the provider's evidence: validate, ask for a revision or dispute.
/// Route arguments: `{'jobId': String}`. Pops with `true` when the job changed.
class TaskEvidenceController extends GetxController {
  final JobRepository _jobs = Get.find<JobRepository>();

  final ViewState state = ViewState();
  final Rxn<JobModel> job = Rxn<JobModel>();
  final RxBool isValidating = false.obs;
  final RxBool isRevising = false.obs;
  final RxBool isDisputing = false.obs;

  late final String jobId;

  bool get isBusy =>
      isValidating.value || isRevising.value || isDisputing.value;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    jobId = args is Map ? asString(args['jobId']) : '';
    if (jobId.isEmpty) {
      state.fail(l10n.activityJobNotFound);
      return;
    }
    load();
  }

  Future<void> load({bool refresh = false}) => state.run(() async {
    job.value = await _jobs.get(jobId);
    return false;
  }, silent: refresh);

  Future<void> validateWork() async {
    if (isBusy) return;
    final confirmed = await showConfirmDialog(
      title: l10n.activityValidateDialogTitle,
      message: l10n.activityValidateDialogMessage,
      confirmLabel: l10n.activityReleasePayment,
    );
    if (!confirmed) return;
    isValidating.value = true;
    try {
      await _jobs.validate(jobId);
      Get.back(result: true);
      Helpers.showSuccess(l10n.activityWorkValidated);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isValidating.value = false;
    }
  }

  Future<void> requestRevision() async {
    if (isBusy) return;
    final text = await showInputDialog(
      title: l10n.activityRevisionDialogTitle,
      hint: l10n.activityRevisionDialogHint,
      confirmLabel: l10n.activitySend,
    );
    if (text == null || text.isEmpty) return;
    isRevising.value = true;
    try {
      await _jobs.requestRevision(jobId, text);
      Get.back(result: true);
      Helpers.showSuccess(l10n.activityRevisionRequested);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isRevising.value = false;
    }
  }

  Future<void> openDispute() async {
    if (isBusy) return;
    final reason = await showInputDialog(
      title: l10n.activityDisputeDialogTitle,
      hint: l10n.activityDisputeDialogHint,
      confirmLabel: l10n.activityOpenDispute,
      maxLines: 4,
    );
    if (reason == null) return;
    if (reason.length < 3) {
      Helpers.showError(l10n.activityDisputeTooShort);
      return;
    }
    isDisputing.value = true;
    try {
      await _jobs.dispute(jobId, reason);
      Get.back(result: true);
      Helpers.showInfo(l10n.activityDisputeOpened);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isDisputing.value = false;
    }
  }
}
