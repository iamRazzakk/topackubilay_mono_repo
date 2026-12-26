import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/core/services/photo_picker.dart';
import 'package:topackubilay/core/widgets/app_button.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/features/agenda/controllers/agenda_controller.dart';
import 'package:topackubilay/features/agenda/controllers/task_evidence_submit_controller.dart';
import 'package:topackubilay/features/agenda/views/agenda_view.dart';
import 'package:topackubilay/features/agenda/views/task_evidence_submit_view.dart';
import 'package:topackubilay/features/agenda/views/widgets/agenda_job_card.dart';

import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';
import 'activity_overflow_test.dart' show longJob, longJobJson, scrollToEnd;

class _MockPhotoPicker extends Mock implements PhotoPicker {}

const _statuses = [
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

UserModel longUser(String fixture) => UserModel.fromJson({
  ...(loadFixtureMap(fixture)['user'] as Map).cast<String, dynamic>(),
  'name': '$longWord $longName',
  'skill': longText,
});

void main() {
  setUpAll(registerFallbacks);

  group('cards', () {
    overflowMatrix('AgendaJobCard in every status, long data', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        Builder(
          builder: (_) => Column(
            children: [
              for (final status in _statuses) ...[
                AgendaJobCard(
                  job: longJob('job_escrow_funded', status: status),
                  onMap: () {},
                  onStart: () {},
                  onSubmitEvidence: () {},
                  onChat: () {},
                ),
                const SizedBox(height: 8),
              ],
              AgendaJobCard(
                job: longJob('job_escrow_funded'),
                isStarting: true,
                onMap: () {},
                onStart: () {},
                onSubmitEvidence: () {},
                onChat: () {},
              ),
            ],
          ),
        ),
        size: size,
        locale: locale,
        wrapInScaffold: true,
      );
      expectNoOverflow(tester);
    });
  });

  group('screens', () {
    late MockJobRepository jobs;
    late StreamController<Map<String, dynamic>> jobUpdates;

    setUp(() {
      Get.testMode = true;
      jobs = MockJobRepository();
      jobUpdates = StreamController<Map<String, dynamic>>.broadcast();
    });

    tearDown(() async {
      await jobUpdates.close();
      Get.reset();
    });

    for (final session in [
      'auth_session_technician_pending',
      'auth_session_employee',
    ]) {
      overflowMatrix('AgendaView ($session)', (tester, size, locale) async {
        final socket = MockSocketService();
        when(() => socket.onJobUpdated).thenAnswer((_) => jobUpdates.stream);
        when(
          () => jobs.list(
            page: any(named: 'page'),
            statuses: any(named: 'statuses'),
          ),
        ).thenAnswer(
          (_) async => pageOf([
            longJob('job_escrow_funded', status: JobStatus.escrowFunded),
            longJob('job_escrow_funded', status: JobStatus.inProgress),
          ]),
        );
        Get.put(
          AgendaController(
            jobs,
            fakeSession(user: longUser(session)),
            socket,
            MockLinkService(),
          ),
        );
        await pumpForOverflow(
          tester,
          const AgendaView(),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester);
        expect(find.byType(AgendaJobCard), findsWidgets);
        await scrollToEnd(tester);
        // Every segment chip.
        for (var i = 1; i < AgendaController.segments.length; i++) {
          // The chips scroll horizontally (the last ones may not be built).
          Get.find<AgendaController>().selectSegment(i);
          await tester.pump(const Duration(milliseconds: 300));
          expectNoOverflow(tester);
        }
      });
    }

    for (final status in [JobStatus.inProgress, JobStatus.evidenceSubmitted]) {
      overflowMatrix('TaskEvidenceSubmitView ($status)', (
        tester,
        size,
        locale,
      ) async {
        final job = JobModel.fromJson(
          longJobJson('job_escrow_funded', status: status),
        );
        when(() => jobs.get(any())).thenAnswer((_) async => job);
        Get.routing.args = {'jobId': job.id};
        Get.put(
          TaskEvidenceSubmitController(
            jobs,
            MockUploadRepository(),
            _MockPhotoPicker(),
          ),
        );
        await pumpForOverflow(
          tester,
          const TaskEvidenceSubmitView(),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester);
        expect(find.text(longText), findsWidgets);
        await scrollToEnd(tester);
        if (status == JobStatus.inProgress) {
          expect(find.byType(AppButton), findsOneWidget);
        }
      }, withKeyboard: true);
    }
  });
}
