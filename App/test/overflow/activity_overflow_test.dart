import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/widgets/app_button.dart';
import 'package:topackubilay/core/services/link_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/features/activity/controllers/activity_controller.dart';
import 'package:topackubilay/features/activity/controllers/task_evidence_controller.dart';
import 'package:topackubilay/features/activity/controllers/work_details_controller.dart';
import 'package:topackubilay/features/activity/views/activity_view.dart';
import 'package:topackubilay/features/activity/views/task_evidence_view.dart';
import 'package:topackubilay/features/activity/views/widgets/job_widgets.dart';
import 'package:topackubilay/features/activity/views/widgets/review_dialog.dart';
import 'package:topackubilay/features/activity/views/work_details_view.dart';

import '../features/home/lifecycle_support.dart';
import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

const _allStatuses = [
  JobStatus.awaitingPayment,
  JobStatus.escrowFunded,
  JobStatus.assigned,
  JobStatus.inProgress,
  JobStatus.evidenceSubmitted,
  JobStatus.completed,
  JobStatus.paidOut,
  JobStatus.disputed,
  JobStatus.refunded,
  JobStatus.cancelled,
];

/// A job fixture with every user-facing text field made very long.
JsonMap longJobJson(String fixture, {String? status}) => {
  ...loadFixtureMap(fixture),
  'status': ?status,
  'code': 'JOB-2026-000000000000000000000000000002',
  'title': longText,
  'description': longText,
  'category': longWord,
  'address': '$longWord $longText',
  'contractor': {
    'type': 'technician',
    'id': 't1',
    'name': longWord,
    'profession': longText,
  },
  'customer': {'id': 'c1', 'name': longWord},
  'amount': 123456789.12,
  'amounts': {
    'subtotal': 123456789.12,
    'vat': 12345678.9,
    'total': 987654321.98,
    'commission': 1234567.89,
    'providerAmount': 987654321.98,
    'currency': 'EUR',
  },
  'tracker': [
    for (var i = 0; i < 5; i++)
      {
        'key': 'k$i',
        'title': i.isEven ? longWord : longText,
        'subtitle': longText,
        'isCompleted': i < 3,
        'at': '2026-12-12T08:40:40.845Z',
      },
  ],
  'evidence': [
    {
      'id': 'e1',
      'note': longWord,
      'summary': longText,
      'photos': <String>[],
      'submittedAt': '2026-12-12T08:40:40.845Z',
    },
  ],
  'revisions': [
    {'text': longWord, 'createdAt': '2026-12-12T08:40:40.845Z'},
    {'text': longText, 'createdAt': '2026-12-12T08:40:40.845Z'},
  ],
  'scheduledFor': '2026-12-20T08:40:40.845Z',
  'completedAt': '2026-12-21T08:40:40.845Z',
  'invoiceAvailable': true,
  'canReview': true,
};

JobModel longJob(String fixture, {String? status}) =>
    JobModel.fromJson(longJobJson(fixture, status: status));

/// Scrolls the screen's list to the end in steps, checking for overflow
/// after each one.
Future<void> scrollToEnd(WidgetTester tester) async {
  for (var i = 0; i < 12; i++) {
    await tester.drag(find.byType(Scrollable).last, const Offset(0, -500));
    await tester.pump();
    expectNoOverflow(tester);
  }
}

void main() {
  setUpAll(() {
    registerFallbacks();
    registerFallbackValue(JobModel.fromJson(loadFixtureMap('job_completed')));
  });

  group('cards', () {
    overflowMatrix(
      'JobStatusChip (every status), trackers, SectionCard, InfoRow',
      (tester, size, locale) async {
        final job = longJob('job_completed');
        await pumpForOverflow(
          tester,
          Builder(
            builder: (_) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    for (final status in _allStatuses)
                      JobStatusChip(status: status),
                    const JobStatusChip(status: longWord),
                  ],
                ),
                // The chip next to a job code, as in the job card header.
                for (final status in [..._allStatuses, longWord])
                  Row(
                    children: [
                      Expanded(child: Text(job.code)),
                      Flexible(child: JobStatusChip(status: status)),
                    ],
                  ),
                CompactTracker(steps: job.tracker),
                SectionCard(
                  title: longText,
                  child: VerticalTracker(steps: job.tracker),
                ),
                SectionCard(
                  title: longWord,
                  child: Column(
                    children: [
                      const InfoRow(label: longWord, value: longWord),
                      InfoRow(label: longText, value: longText, bold: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
          size: size,
          locale: locale,
          wrapInScaffold: true,
        );
        expectNoOverflow(tester);
      },
    );

    overflowMatrix('ReviewDialog', (tester, size, locale) async {
      await pumpForOverflow(
        tester,
        Scaffold(body: ReviewDialog(onSubmit: (_, _) async => true)),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      await tester.enterText(find.byType(TextFormField), '$longWord $longText');
      await tester.pump();
      expectNoOverflow(tester);
    }, withKeyboard: true);
  });

  group('screens', () {
    late StreamController<JsonMap> jobStream;
    late MockJobRepository jobs;

    setUp(() {
      Get.testMode = true;
      jobs = MockJobRepository();
      final socket = withLifecycle(MockSocketService());
      jobStream = StreamController<JsonMap>.broadcast();
      when(() => socket.onJobUpdated).thenAnswer((_) => jobStream.stream);
      Get.put<JobRepository>(jobs);
      Get.put<ReviewRepository>(MockReviewRepository());
      Get.put<SocketService>(socket);
      Get.put<JobCheckout>(MockJobCheckout());
      Get.put<LinkService>(withLifecycle(MockLinkService()));
    });

    tearDown(() async {
      await jobStream.close();
      Get.reset();
    });

    overflowMatrix('ActivityView (job cards in every status, filter chips)', (
      tester,
      size,
      locale,
    ) async {
      when(
        () => jobs.list(
          page: any(named: 'page'),
          statuses: any(named: 'statuses'),
        ),
      ).thenAnswer(
        (_) async => pageOf([
          longJob('job_awaiting_payment', status: JobStatus.awaitingPayment),
          for (final status in _allStatuses)
            longJob('job_completed', status: status),
        ]),
      );
      Get.put(ActivityController());
      await pumpForOverflow(
        tester,
        const ActivityView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      expect(find.byType(JobStatusChip), findsWidgets);
      expect(find.byType(CompactTracker), findsWidgets);
      for (var i = 0; i < 8; i++) {
        await tester.drag(find.byType(Scrollable).last, const Offset(0, -500));
        await tester.pump();
        expectNoOverflow(tester);
      }
    });

    for (final (fixture, status) in [
      ('job_awaiting_payment', JobStatus.awaitingPayment),
      ('job_completed', JobStatus.evidenceSubmitted),
      ('job_completed', JobStatus.completed),
    ]) {
      overflowMatrix('WorkDetailsView ($status)', (tester, size, locale) async {
        final job = longJob(fixture, status: status);
        when(() => jobs.get(any())).thenAnswer((_) async => job);
        Get.routing.args = {'jobId': job.id};
        Get.put(WorkDetailsController());
        await pumpForOverflow(
          tester,
          const WorkDetailsView(),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester);
        expect(find.byType(InfoRow), findsWidgets);
        await scrollToEnd(tester);
        expectNoOverflow(tester);
        expect(find.byType(AppButton), findsWidgets);
      });
    }

    overflowMatrix('TaskEvidenceView (evidence, revisions, actions)', (
      tester,
      size,
      locale,
    ) async {
      final job = longJob(
        'job_evidence_submitted_technician_view',
        status: JobStatus.evidenceSubmitted,
      );
      when(() => jobs.get(any())).thenAnswer((_) async => job);
      Get.routing.args = {'jobId': job.id};
      Get.put(TaskEvidenceController());
      await pumpForOverflow(
        tester,
        const TaskEvidenceView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      expect(find.text(longText), findsWidgets);
      await scrollToEnd(tester);
      expectNoOverflow(tester);
      expect(find.byType(AppButton), findsWidgets);
    });
  });
}
