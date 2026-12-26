import 'dart:async';

import 'package:get/get.dart';

import '../../../app/flows/job_checkout.dart';
import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_response.dart';
import '../../../core/services/socket_service.dart';
import '../../../core/utils/paged_list.dart';
import '../../../data/models/job_model.dart';
import '../../../data/repositories/job_repository.dart';
import 'payment_feedback.dart';

/// Customer "Activity" tab: jobs + escrow tracker. No route arguments.
class ActivityFilter {
  const ActivityFilter(this.key, this.statuses);

  /// all / awaiting_payment / in_progress / completed
  final String key;

  String get label => switch (key) {
    'awaiting_payment' => l10n.activityFilterAwaitingPayment,
    'in_progress' => l10n.activityFilterInProgress,
    'completed' => l10n.activityFilterCompleted,
    _ => l10n.activityFilterAll,
  };

  /// null = all statuses.
  final List<String>? statuses;
}

class ActivityController extends GetxController {
  final JobRepository _jobs = Get.find<JobRepository>();
  final SocketService _socket = Get.find<SocketService>();

  static const filters = <ActivityFilter>[
    ActivityFilter('all', null),
    ActivityFilter('awaiting_payment', [JobStatus.awaitingPayment]),
    ActivityFilter('in_progress', [
      JobStatus.escrowFunded,
      JobStatus.assigned,
      JobStatus.inProgress,
      JobStatus.evidenceSubmitted,
    ]),
    ActivityFilter('completed', [JobStatus.completed, JobStatus.paidOut]),
  ];

  final RxInt filterIndex = 0.obs;
  final RxnString payingJobId = RxnString();
  late final PagedList<JobModel> jobs = PagedList(
    (page) =>
        _jobs.list(page: page, statuses: filters[filterIndex.value].statuses),
  );
  StreamSubscription<JsonMap>? _jobSub;

  @override
  void onInit() {
    super.onInit();
    jobs.refresh();
    _jobSub = _socket.onJobUpdated.listen(_onJobUpdated);
  }

  @override
  void onClose() {
    _jobSub?.cancel();
    super.onClose();
  }

  void selectFilter(int index) {
    if (index == filterIndex.value) return;
    filterIndex.value = index;
    jobs.refresh();
  }

  void _onJobUpdated(JsonMap payload) {
    final job = asMapOrNull(payload['job']);
    final statuses = filters[filterIndex.value].statuses;
    if (job != null) {
      final updated = JobModel.fromJson(job);
      final fits = statuses == null || statuses.contains(updated.status);
      if (fits && jobs.items.any((item) => item.id == updated.id)) {
        jobs.replaceWhere((item) => item.id == updated.id, updated);
        return;
      }
    }
    jobs.refresh(silent: true);
  }

  Future<void> payNow(JobModel job) async {
    if (payingJobId.value != null) return;
    payingJobId.value = job.id;
    try {
      final result = await Get.find<JobCheckout>().payJob(job);
      showPaymentOutcome(result);
      if (result.isPaid) await jobs.refresh(silent: true);
    } finally {
      payingJobId.value = null;
    }
  }

  Future<void> openJob(JobModel job) async {
    await Get.toNamed(Routes.WORK_DETAILS, arguments: {'jobId': job.id});
    jobs.refresh(silent: true);
  }
}
