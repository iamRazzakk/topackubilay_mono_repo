import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';
import 'package:topackubilay/features/activity/controllers/task_evidence_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockJobRepository jobs;
  final evidenceJob = JobModel.fromJson(loadFixtureMap('job_evidence_submitted_technician_view'));
  final completed = JobModel.fromJson(loadFixtureMap('job_completed'));
  final jobId = evidenceJob.id;

  setUp(() {
    Get.testMode = true;
    Get.routing.args = {'jobId': jobId};
    jobs = MockJobRepository();
    when(() => jobs.get(any())).thenAnswer((_) async => evidenceJob);
    Get.put<JobRepository>(jobs);
  });

  tearDown(Get.reset);

  TaskEvidenceController create() => Get.put(TaskEvidenceController());

  /// MAIN → TASK_EVIDENCE in the harness; returns the controller and the future
  /// of the TASK_EVIDENCE route (its pop result).
  Future<(TaskEvidenceController, Future<dynamic>)> open(WidgetTester tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final popped = Get.toNamed(Routes.TASK_EVIDENCE, arguments: {'jobId': jobId})!;
    await pumpTransitions(tester);
    final controller = create();
    await tester.pump();
    return (controller, popped);
  }

  Future<void> typeAndSubmit(WidgetTester tester, String text, String button) async {
    await tester.enterText(find.byType(TextFormField), text);
    await tester.tap(find.text(button));
    await pumpTransitions(tester);
  }

  group('load', () {
    test('success', () async {
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isSuccess, isTrue);
      expect(controller.job.value?.status, JobStatus.evidenceSubmitted);
      verify(() => jobs.get(jobId)).called(1);
    });

    test('missing jobId → error', () async {
      Get.routing.args = {};
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isError, isTrue);
      expect(controller.state.errorMessage.value, 'This job could not be found.');
      verifyZeroInteractions(jobs);
    });

    test('error', () async {
      when(() => jobs.get(any())).thenThrow(const ApiException('Not your job', statusCode: 403));
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isError, isTrue);
      expect(controller.state.errorMessage.value, 'Not your job');
    });
  });

  group('validate', () {
    testWidgets('confirmed → validate, pop with true, success snackbar', (tester) async {
      final (controller, popped) = await open(tester);
      when(() => jobs.validate(jobId)).thenAnswer((_) async => completed);

      final future = controller.validateWork();
      await pumpTransitions(tester);
      expect(find.text('Validate & release payment?'), findsOneWidget);
      await tester.tap(find.text('Release payment'));
      await pumpTransitions(tester);
      await future;
      await pumpTransitions(tester);

      verify(() => jobs.validate(jobId)).called(1);
      expect(await popped, isTrue);
      expect(Get.currentRoute, Routes.MAIN);
      expect(find.text('Work validated. The payment is released to the provider.'), findsOneWidget);
      expect(controller.isValidating.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('dialog cancelled → nothing', (tester) async {
      final (controller, _) = await open(tester);

      final future = controller.validateWork();
      await pumpTransitions(tester);
      await tester.tap(find.text('Cancel'));
      await pumpTransitions(tester);
      await future;

      verifyNever(() => jobs.validate(any()));
      expect(Get.currentRoute, Routes.TASK_EVIDENCE);
    });

    testWidgets('server error → stays with the error snackbar', (tester) async {
      final (controller, _) = await open(tester);
      when(() => jobs.validate(jobId)).thenThrow(const ApiException('Evidence was not submitted yet', statusCode: 409));

      final future = controller.validateWork();
      await pumpTransitions(tester);
      await tester.tap(find.text('Release payment'));
      await pumpTransitions(tester);
      await future;
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.TASK_EVIDENCE);
      expect(find.text('Evidence was not submitted yet'), findsOneWidget);
      expect(controller.isValidating.value, isFalse);
      await settleSnackbars(tester);
    });

    test('ignored while another action is running', () async {
      final controller = create();
      await pumpEventQueue();
      controller.isDisputing.value = true;

      expect(controller.isBusy, isTrue);
      await controller.validateWork();
      await controller.requestRevision();
      await controller.openDispute();

      verifyNever(() => jobs.validate(any()));
      verifyNever(() => jobs.requestRevision(any(), any()));
      verifyNever(() => jobs.dispute(any(), any()));
    });
  });

  group('revision', () {
    testWidgets('text sent → revision requested, pop with true', (tester) async {
      final (controller, popped) = await open(tester);
      when(() => jobs.requestRevision(any(), any())).thenAnswer((_) async => evidenceJob);

      final future = controller.requestRevision();
      await pumpTransitions(tester);
      expect(find.text('Request a revision'), findsOneWidget);
      await typeAndSubmit(tester, '  Please reseal the left joint  ', 'Send');
      await future;
      await pumpTransitions(tester);

      verify(() => jobs.requestRevision(jobId, 'Please reseal the left joint')).called(1);
      expect(await popped, isTrue);
      expect(find.text('Revision requested. The provider has been notified.'), findsOneWidget);
      expect(controller.isRevising.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('empty text is rejected by the dialog; cancel sends nothing', (tester) async {
      final (controller, _) = await open(tester);

      final future = controller.requestRevision();
      await pumpTransitions(tester);
      await tester.tap(find.text('Send'));
      await pumpTransitions(tester);
      expect(find.text('This field is required'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await pumpTransitions(tester);
      await future;

      verifyNever(() => jobs.requestRevision(any(), any()));
      expect(Get.currentRoute, Routes.TASK_EVIDENCE);
    });

    testWidgets('server error → error snackbar', (tester) async {
      final (controller, _) = await open(tester);
      when(() => jobs.requestRevision(any(), any())).thenThrow(const ApiException('Too many revisions', statusCode: 422));

      final future = controller.requestRevision();
      await pumpTransitions(tester);
      await typeAndSubmit(tester, 'Redo it', 'Send');
      await future;
      await pumpTransitions(tester);

      expect(find.text('Too many revisions'), findsOneWidget);
      expect(Get.currentRoute, Routes.TASK_EVIDENCE);
      await settleSnackbars(tester);
    });
  });

  group('dispute', () {
    testWidgets('reason sent → dispute opened, pop with true, info snackbar', (tester) async {
      final (controller, popped) = await open(tester);
      when(() => jobs.dispute(any(), any())).thenAnswer((_) async => evidenceJob);

      final future = controller.openDispute();
      await pumpTransitions(tester);
      expect(find.text('Open a dispute'), findsWidgets);
      await typeAndSubmit(tester, 'Water still leaking', 'Open dispute');
      await future;
      await pumpTransitions(tester);

      verify(() => jobs.dispute(jobId, 'Water still leaking')).called(1);
      expect(await popped, isTrue);
      expect(find.text('Dispute opened. Our team will review it and contact you.'), findsOneWidget);
      expect(controller.isDisputing.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('reason shorter than 3 characters → error, no request', (tester) async {
      final (controller, _) = await open(tester);

      final future = controller.openDispute();
      await pumpTransitions(tester);
      await typeAndSubmit(tester, 'no', 'Open dispute');
      await future;
      await pumpTransitions(tester);

      verifyNever(() => jobs.dispute(any(), any()));
      expect(find.text('Please describe the problem in at least 3 characters.'), findsOneWidget);
      expect(Get.currentRoute, Routes.TASK_EVIDENCE);
      await settleSnackbars(tester);
    });

    testWidgets('server error → error snackbar', (tester) async {
      final (controller, _) = await open(tester);
      when(() => jobs.dispute(any(), any())).thenThrow(const ApiException('A dispute is already open', statusCode: 409));

      final future = controller.openDispute();
      await pumpTransitions(tester);
      await typeAndSubmit(tester, 'Broken again', 'Open dispute');
      await future;
      await pumpTransitions(tester);

      expect(find.text('A dispute is already open'), findsOneWidget);
      expect(controller.isDisputing.value, isFalse);
      await settleSnackbars(tester);
    });
  });
}
