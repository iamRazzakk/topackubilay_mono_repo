import 'dart:async';

import 'package:get/get.dart';

import '../../../app/flows/job_checkout.dart';
import '../../../app/routes/app_routes.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/api_response.dart';
import '../../../core/services/link_service.dart';
import '../../../core/services/socket_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/view_state.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/job_model.dart';
import '../../../data/repositories/job_repository.dart';
import '../../../data/repositories/review_repository.dart';
import 'payment_feedback.dart';

/// Job details for the customer.
/// Route arguments: `{'jobId': String}`.
class WorkDetailsController extends GetxController {
  final JobRepository _jobs = Get.find<JobRepository>();
  final ReviewRepository _reviews = Get.find<ReviewRepository>();
  final SocketService _socket = Get.find<SocketService>();

  final ViewState state = ViewState();
  final Rxn<JobModel> job = Rxn<JobModel>();
  final RxBool isPaying = false.obs;
  final RxBool isCancelling = false.obs;
  final RxBool isLoadingInvoice = false.obs;

  late final String jobId;
  StreamSubscription<JsonMap>? _jobSub;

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
    _jobSub = _socket.onJobUpdated.listen((payload) {
      final updated = asMapOrNull(payload['job']);
      final id = updated != null
          ? asString(updated['id'])
          : asString(payload['jobId']);
      if (id == jobId) load(refresh: true);
    });
  }

  @override
  void onClose() {
    _jobSub?.cancel();
    super.onClose();
  }

  Future<void> load({bool refresh = false}) => state.run(() async {
    job.value = await _jobs.get(jobId);
    return false;
  }, silent: refresh);

  Future<void> pay() async {
    final current = job.value;
    if (current == null || isPaying.value) return;
    isPaying.value = true;
    try {
      final result = await Get.find<JobCheckout>().payJob(current);
      showPaymentOutcome(result.payment);
      if (result.isPaid) await load(refresh: true);
    } finally {
      isPaying.value = false;
    }
  }

  Future<void> cancel() async {
    final confirmed = await showConfirmDialog(
      title: 'Cancel this job?',
      message:
          'The job will be cancelled and the provider notified. This cannot be undone.',
      confirmLabel: 'Cancel job',
      cancelLabel: 'Keep',
      destructive: true,
    );
    if (!confirmed) return;
    isCancelling.value = true;
    try {
      job.value = await _jobs.cancel(jobId);
      Helpers.showSuccess('The job was cancelled.');
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isCancelling.value = false;
    }
  }

  Future<void> openInvoice() async {
    isLoadingInvoice.value = true;
    try {
      final invoice = await _jobs.invoice(jobId);
      final opened = await Get.find<LinkService>().openUrl(invoice.url);
      if (!opened) Helpers.showError('Could not open the invoice.');
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isLoadingInvoice.value = false;
    }
  }

  /// Returns true when the review was saved (the dialog closes).
  Future<bool> submitReview(int rating, String text) async {
    try {
      await _reviews.create(jobId: jobId, rating: rating, text: text.trim());
      Helpers.showSuccess('Thanks for your review!');
      unawaited(load(refresh: true));
      return true;
    } on ApiException catch (error) {
      Helpers.showApiError(error);
      return false;
    }
  }

  Future<void> reviewEvidence() async {
    final result = await Get.toNamed(
      Routes.TASK_EVIDENCE,
      arguments: {'jobId': jobId},
    );
    if (result == true) await load(refresh: true);
  }

  void openChat() {
    final current = job.value;
    final conversationId = current?.conversationId;
    if (current == null || conversationId == null) return;
    Get.toNamed(
      Routes.CHAT_CONVERSATION,
      arguments: {
        'conversationId': conversationId,
        'title': current.contractor?.name ?? current.title,
      },
    );
  }
}
