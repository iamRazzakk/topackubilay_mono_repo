import 'dart:async';

import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/link_service.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/socket_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/paged_list.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/job_model.dart';
import '../../../data/repositories/job_repository.dart';

/// One tab of the planner and the job statuses it lists.
class AgendaSegment {
  const AgendaSegment(this.label, this.statuses);

  final String label;
  final List<String> statuses;
}

/// Technician "Planner" / employee "Assigned deployment" tab.
/// Bottom tab: reads no route arguments.
class AgendaController extends GetxController {
  AgendaController(this._jobs, this._session, this._socket, this._links);

  final JobRepository _jobs;
  final SessionService _session;
  final SocketService _socket;
  final LinkService _links;

  static const segments = [
    AgendaSegment('Upcoming', [JobStatus.escrowFunded, JobStatus.assigned]),
    AgendaSegment('In progress', [JobStatus.inProgress]),
    AgendaSegment('Review', [JobStatus.evidenceSubmitted]),
    AgendaSegment('Done', [JobStatus.completed, JobStatus.paidOut]),
  ];

  final RxInt selected = 0.obs;
  final RxnString startingJobId = RxnString();
  late final List<PagedList<JobModel>> lists = [
    for (final segment in segments)
      PagedList<JobModel>(
        (page) => _jobs.list(page: page, statuses: segment.statuses),
      ),
  ];
  final Set<int> _loaded = {};
  StreamSubscription<Object?>? _jobSub;

  bool get isEmployee => _session.isEmployee;
  String get title => isEmployee ? 'Assigned deployment' : 'Planner';
  String get userName => _session.currentUser.value?.name ?? '';
  String? get userAvatar => _session.currentUser.value?.avatar;
  String? get userSkill => _session.currentUser.value?.skill;
  PagedList<JobModel> get current => lists[selected.value];

  @override
  void onInit() {
    super.onInit();
    _ensureLoaded(0);
    _jobSub = _socket.onJobUpdated.listen((_) => refreshAll());
  }

  @override
  void onClose() {
    _jobSub?.cancel();
    super.onClose();
  }

  void selectSegment(int index) {
    selected.value = index;
    _ensureLoaded(index);
  }

  void _ensureLoaded(int index) {
    if (_loaded.add(index)) lists[index].refresh();
  }

  /// Silent refresh of every segment already opened (statuses move between tabs).
  Future<void> refreshAll() => Future.wait([
    for (final index in _loaded) lists[index].refresh(silent: true),
  ]);

  Future<void> startJob(JobModel job) async {
    final confirmed = await showConfirmDialog(
      title: 'Start job',
      message:
          'Start "${job.title}" now? The customer will be notified that work has begun.',
      confirmLabel: 'Start',
    );
    if (!confirmed) return;
    startingJobId.value = job.id;
    try {
      await _jobs.start(job.id);
      Helpers.showSuccess('Job started');
      await refreshAll();
      _ensureLoaded(1);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      startingJobId.value = null;
    }
  }

  Future<void> submitEvidence(JobModel job) async {
    final result = await Get.toNamed(
      Routes.TECHNICIAN_EVIDENCE,
      arguments: {'jobId': job.id},
    );
    if (result == true) await refreshAll();
  }

  void openChat(JobModel job) => Get.toNamed(
    Routes.CHAT_CONVERSATION,
    arguments: {
      'conversationId': job.conversationId,
      'title': job.customer?.name ?? job.title,
    },
  );

  void openMap(JobModel job) => _links.openMap(address: job.address);
}
