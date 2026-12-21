import 'package:get/get.dart';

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
      state.fail('This job could not be found.');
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
      title: 'Validate & release payment?',
      message:
          'The money held in escrow will be released to the provider. This cannot be undone.',
      confirmLabel: 'Release payment',
    );
    if (!confirmed) return;
    isValidating.value = true;
    try {
      await _jobs.validate(jobId);
      Get.back(result: true);
      Helpers.showSuccess(
        'Work validated. The payment is released to the provider.',
      );
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isValidating.value = false;
    }
  }

  Future<void> requestRevision() async {
    if (isBusy) return;
    final text = await showInputDialog(
      title: 'Request a revision',
      hint: 'Explain what still needs to be done',
      confirmLabel: 'Send',
    );
    if (text == null || text.isEmpty) return;
    isRevising.value = true;
    try {
      await _jobs.requestRevision(jobId, text);
      Get.back(result: true);
      Helpers.showSuccess(
        'Revision requested. The provider has been notified.',
      );
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isRevising.value = false;
    }
  }

  Future<void> openDispute() async {
    if (isBusy) return;
    final reason = await showInputDialog(
      title: 'Open a dispute',
      hint: 'Describe the problem (at least 3 characters)',
      confirmLabel: 'Open dispute',
      maxLines: 4,
    );
    if (reason == null) return;
    if (reason.length < 3) {
      Helpers.showError(
        'Please describe the problem in at least 3 characters.',
      );
      return;
    }
    isDisputing.value = true;
    try {
      await _jobs.dispute(jobId, reason);
      Get.back(result: true);
      Helpers.showInfo(
        'Dispute opened. Our team will review it and contact you.',
      );
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isDisputing.value = false;
    }
  }
}
