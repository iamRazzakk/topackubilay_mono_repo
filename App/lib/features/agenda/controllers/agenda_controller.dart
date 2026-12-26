import 'dart:async';

import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/link_service.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/socket_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/paged_list.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/job_model.dart';
import '../../../data/repositories/job_repository.dart';

/// Planner tabs.
enum AgendaSegmentId { upcoming, inProgress, review, done }

/// One tab of the planner and the job statuses it lists.
class AgendaSegment {
  const AgendaSegment(this.id, this.statuses);

  final AgendaSegmentId id;
  final List<String> statuses;

  /// Chip label, in the current language.
  String get label => switch (id) {
    AgendaSegmentId.upcoming => l10n.agendaSegmentUpcoming,
    AgendaSegmentId.inProgress => l10n.agendaSegmentInProgress,
    AgendaSegmentId.review => l10n.agendaSegmentReview,
    AgendaSegmentId.done => l10n.agendaSegmentDone,
  };

  /// Empty-state title, in the current language.
  String get emptyTitle => switch (id) {
    AgendaSegmentId.upcoming => l10n.agendaEmptyUpcoming,
    AgendaSegmentId.inProgress => l10n.agendaEmptyInProgress,
    AgendaSegmentId.review => l10n.agendaEmptyReview,
    AgendaSegmentId.done => l10n.agendaEmptyDone,
  };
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
    AgendaSegment(AgendaSegmentId.upcoming, [
      JobStatus.escrowFunded,
      JobStatus.assigned,
    ]),
    AgendaSegment(AgendaSegmentId.inProgress, [JobStatus.inProgress]),
    AgendaSegment(AgendaSegmentId.review, [JobStatus.evidenceSubmitted]),
    AgendaSegment(AgendaSegmentId.done, [
      JobStatus.completed,
      JobStatus.paidOut,
    ]),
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
  String get title =>
      isEmployee ? l10n.agendaTitleAssigned : l10n.agendaTitlePlanner;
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
      title: l10n.agendaStartJob,
      message: l10n.agendaStartJobMessage(job.title),
      confirmLabel: l10n.agendaStart,
    );
    if (!confirmed) return;
    startingJobId.value = job.id;
    try {
      await _jobs.start(job.id);
      Helpers.showSuccess(l10n.agendaJobStarted);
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
