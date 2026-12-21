import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/features/agenda/controllers/agenda_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import '../profile/test_support.dart';

void main() {
  late MockJobRepository jobs;
  late MockSocketService socket;
  late MockLinkService links;
  late StreamController<Map<String, dynamic>> jobUpdates;
  final job = JobModel.fromJson(loadFixtureMap('job_escrow_funded'));

  const upcoming = [JobStatus.escrowFunded, JobStatus.assigned];
  const inProgress = [JobStatus.inProgress];
  const review = [JobStatus.evidenceSubmitted];
  const done = [JobStatus.completed, JobStatus.paidOut];

  setUp(() {
    Get.testMode = true;
    jobs = MockJobRepository();
    socket = MockSocketService();
    links = MockLinkService();
    jobUpdates = StreamController<Map<String, dynamic>>.broadcast();
    when(() => socket.onJobUpdated).thenAnswer((_) => jobUpdates.stream);
    when(() => jobs.list(page: any(named: 'page'), statuses: any(named: 'statuses'))).thenAnswer((_) async => pageOf([job]));
  });

  tearDown(() async {
    await jobUpdates.close();
    Get.reset();
  });

  AgendaController create({String session = 'auth_session_technician_pending'}) =>
      Get.put(AgendaController(jobs, fakeSession(user: userFromSession(session)), socket, links));

  test('onInit loads the Upcoming segment only', () async {
    final c = create();
    await pumpEventQueue();
    verify(() => jobs.list(page: 1, statuses: upcoming)).called(1);
    verifyNoMoreInteractions(jobs);
    expect(c.current.items.single.id, job.id);
    expect(c.current.state.isSuccess, isTrue);
  });

  test('empty and error states', () async {
    when(() => jobs.list(page: 1, statuses: upcoming)).thenAnswer((_) async => pageOf(<JobModel>[]));
    when(() => jobs.list(page: 1, statuses: inProgress)).thenThrow(const ApiException('Server down', statusCode: 500));
    final c = create();
    await pumpEventQueue();
    expect(c.lists[0].state.isEmpty, isTrue);
    c.selectSegment(1);
    await pumpEventQueue();
    expect(c.current.state.isError, isTrue);
    expect(c.current.state.errorMessage.value, 'Server down');
  });

  test('each segment maps to its statuses and loads once', () async {
    final c = create();
    await pumpEventQueue();
    c.selectSegment(1);
    c.selectSegment(2);
    c.selectSegment(3);
    c.selectSegment(1);
    c.selectSegment(0);
    await pumpEventQueue();
    expect(c.selected.value, 0);
    verify(() => jobs.list(page: 1, statuses: upcoming)).called(1);
    verify(() => jobs.list(page: 1, statuses: inProgress)).called(1);
    verify(() => jobs.list(page: 1, statuses: review)).called(1);
    verify(() => jobs.list(page: 1, statuses: done)).called(1);
  });

  test('socket job update silently refreshes opened segments', () async {
    final c = create();
    await pumpEventQueue();
    c.selectSegment(2);
    await pumpEventQueue();
    clearInteractions(jobs);

    jobUpdates.add({'jobId': job.id});
    await pumpEventQueue();

    verify(() => jobs.list(page: 1, statuses: upcoming)).called(1);
    verify(() => jobs.list(page: 1, statuses: review)).called(1);
    verifyNever(() => jobs.list(page: any(named: 'page'), statuses: inProgress));
    expect(c.current.state.isSuccess, isTrue);
  });

  test('onClose cancels the socket subscription', () async {
    create();
    await pumpEventQueue();
    expect(jobUpdates.hasListener, isTrue);
    Get.delete<AgendaController>();
    expect(jobUpdates.hasListener, isFalse);
  });

  test('title and user info: technician vs employee', () {
    final tech = AgendaController(jobs, fakeSession(user: userFromSession('auth_session_technician_pending')), socket, links);
    expect(tech.isEmployee, isFalse);
    expect(tech.title, 'Planner');
    final employeeUser = userFromSession('auth_session_employee');
    final employee = AgendaController(jobs, fakeSession(user: employeeUser), socket, links);
    expect(employee.isEmployee, isTrue);
    expect(employee.title, 'Assigned deployment');
    expect(employee.userName, employeeUser.name);
  });

  test('openMap passes the job address', () {
    when(() => links.openMap(address: any(named: 'address'))).thenAnswer((_) async => true);
    final c = AgendaController(jobs, fakeSession(), socket, links);
    c.openMap(job);
    verify(() => links.openMap(address: 'Grand-Place 1, Brussels')).called(1);
  });

  group('startJob', () {
    testWidgets('confirm → starts, success snackbar, refreshes and loads In progress', (tester) async {
      when(() => jobs.start(job.id)).thenAnswer((_) async => job);
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = create();
      await tester.pump();
      clearInteractions(jobs);

      final future = c.startJob(job);
      await tester.pump();
      expect(find.text('Start job'), findsOneWidget);
      await tapDialogButton(tester, 'Start');
      await future;
      await pumpTransitions(tester);

      verify(() => jobs.start(job.id)).called(1);
      verify(() => jobs.list(page: 1, statuses: upcoming)).called(1);
      verify(() => jobs.list(page: 1, statuses: inProgress)).called(1);
      expect(c.startingJobId.value, isNull);
      expect(find.text('Job started'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('cancel → nothing', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = create();
      await tester.pump();
      final future = c.startJob(job);
      await tester.pump();
      await tapDialogButton(tester, 'Cancel');
      await future;
      verifyNever(() => jobs.start(any()));
    });

    testWidgets('error → message, no extra loads', (tester) async {
      when(() => jobs.start(job.id)).thenThrow(const ApiException('Job cannot be started', statusCode: 409));
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = create();
      await tester.pump();
      clearInteractions(jobs);
      final future = c.startJob(job);
      await tester.pump();
      await tapDialogButton(tester, 'Start');
      await future;
      await pumpTransitions(tester);

      expect(find.text('Job cannot be started'), findsOneWidget);
      verifyNever(() => jobs.list(page: any(named: 'page'), statuses: any(named: 'statuses')));
      expect(c.startingJobId.value, isNull);
      await settleSnackbars(tester);
    });
  });

  group('submitEvidence', () {
    testWidgets('opens evidence screen with jobId; reloads when it returns true', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = create();
      await tester.pump();
      clearInteractions(jobs);

      final future = c.submitEvidence(job);
      await pumpTransitions(tester);
      expect(Get.currentRoute, Routes.TECHNICIAN_EVIDENCE);
      expect(Get.arguments, {'jobId': job.id});

      Get.back(result: true);
      await pumpTransitions(tester);
      await future;
      expect(Get.currentRoute, Routes.MAIN);
      verify(() => jobs.list(page: 1, statuses: upcoming)).called(1);
    });

    testWidgets('no reload when popped without result', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = create();
      await tester.pump();
      clearInteractions(jobs);

      final future = c.submitEvidence(job);
      await pumpTransitions(tester);
      Get.back();
      await pumpTransitions(tester);
      await future;
      verifyNever(() => jobs.list(page: any(named: 'page'), statuses: any(named: 'statuses')));
    });
  });

  testWidgets('openChat opens the conversation with the customer name', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final c = create();
    await tester.pump();
    c.openChat(job);
    await pumpTransitions(tester);
    expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
    expect(Get.arguments, {'conversationId': '6b1d088757e4163d36abd1a4', 'title': 'Claire Customer'});
  });
}
