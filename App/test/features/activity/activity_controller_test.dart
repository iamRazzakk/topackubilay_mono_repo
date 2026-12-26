import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/payment_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';
import 'package:topackubilay/features/activity/controllers/activity_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import '../home/lifecycle_support.dart';

void main() {
  late MockJobRepository jobs;
  late MockSocketService socket;
  late MockJobCheckout checkout;
  late StreamController<JsonMap> jobStream;

  final completed = JobModel.fromJson(loadFixtureMap('job_completed'));
  final awaiting = JobModel.fromJson(loadFixtureMap('job_awaiting_payment'));
  final escrowJson = loadFixtureMap('job_escrow_funded');

  void stubList(Future<Paginated<JobModel>> Function(Invocation) answer) {
    when(() => jobs.list(page: any(named: 'page'), statuses: any(named: 'statuses'))).thenAnswer(answer);
  }

  setUpAll(() {
    registerFallbacks();
    registerFallbackValue(awaiting);
  });

  setUp(() {
    Get.testMode = true;
    jobs = MockJobRepository();
    socket = withLifecycle(MockSocketService());
    checkout = MockJobCheckout();
    jobStream = StreamController<JsonMap>.broadcast();
    when(() => socket.onJobUpdated).thenAnswer((_) => jobStream.stream);
    stubList((_) async => pageOf([awaiting]));
    Get.put<JobRepository>(jobs);
    Get.put<SocketService>(socket);
    Get.put<JobCheckout>(checkout);
  });

  tearDown(() async {
    await jobStream.close();
    Get.reset();
  });

  ActivityController create() => Get.put(ActivityController());

  group('load', () {
    test('all jobs on start (no status filter)', () async {
      final controller = create();
      await pumpEventQueue();

      expect(controller.jobs.state.isSuccess, isTrue);
      expect(controller.jobs.items.single.id, awaiting.id);
      verify(() => jobs.list(page: 1, statuses: null)).called(1);
    });

    test('empty', () async {
      stubList((_) async => pageOf(<JobModel>[]));
      final controller = create();
      await pumpEventQueue();

      expect(controller.jobs.state.isEmpty, isTrue);
    });

    test('error', () async {
      stubList((_) async => throw const ApiException('Jobs unavailable', statusCode: 500));
      final controller = create();
      await pumpEventQueue();

      expect(controller.jobs.state.isError, isTrue);
      expect(controller.jobs.state.errorMessage.value, 'Jobs unavailable');
    });
  });

  group('filters', () {
    test('each filter sends its statuses; re-selecting is a no-op', () async {
      final controller = create();
      await pumpEventQueue();

      controller.selectFilter(1);
      await pumpEventQueue();
      verify(() => jobs.list(page: 1, statuses: [JobStatus.awaitingPayment])).called(1);

      controller.selectFilter(2);
      await pumpEventQueue();
      verify(() => jobs.list(page: 1, statuses: [
            JobStatus.escrowFunded,
            JobStatus.assigned,
            JobStatus.inProgress,
            JobStatus.evidenceSubmitted,
          ])).called(1);

      controller.selectFilter(3);
      await pumpEventQueue();
      verify(() => jobs.list(page: 1, statuses: [JobStatus.completed, JobStatus.paidOut])).called(1);
      expect(controller.filterIndex.value, 3);

      clearInteractions(jobs);
      controller.selectFilter(3);
      await pumpEventQueue();
      verifyNever(() => jobs.list(page: any(named: 'page'), statuses: any(named: 'statuses')));
    });

    test('loadMore keeps the filter and asks for page 2', () async {
      stubList((invocation) async => pageOf(
            [invocation.namedArguments[#page] == 1 ? awaiting : completed],
            page: invocation.namedArguments[#page] as int,
            totalPages: 2,
          ));
      final controller = create();
      await pumpEventQueue();
      controller.selectFilter(1);
      await pumpEventQueue();

      await controller.jobs.loadMore();

      verify(() => jobs.list(page: 2, statuses: [JobStatus.awaitingPayment])).called(1);
      expect(controller.jobs.items.length, 2);
      expect(controller.jobs.hasMore.value, isFalse);
    });
  });

  group('socket job.updated', () {
    test('a listed job that still fits the filter is replaced in place', () async {
      final controller = create();
      await pumpEventQueue();
      clearInteractions(jobs);

      jobStream.add({'job': escrowJson});
      await pumpEventQueue();

      expect(controller.jobs.items.single.status, JobStatus.escrowFunded);
      verifyNever(() => jobs.list(page: any(named: 'page'), statuses: any(named: 'statuses')));
    });

    test('a job that no longer fits the filter triggers a silent refresh', () async {
      final controller = create();
      await pumpEventQueue();
      controller.selectFilter(1);
      await pumpEventQueue();
      clearInteractions(jobs);

      jobStream.add({'job': escrowJson});
      await pumpEventQueue();

      verify(() => jobs.list(page: 1, statuses: [JobStatus.awaitingPayment])).called(1);
    });

    test('a payload without a job refreshes', () async {
      create();
      await pumpEventQueue();
      clearInteractions(jobs);

      jobStream.add({'jobId': 'x'});
      await pumpEventQueue();

      verify(() => jobs.list(page: 1, statuses: null)).called(1);
    });
  });

  group('payNow', () {
    testWidgets('paid → success snackbar and the list refreshes', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      when(() => checkout.payJob(any()))
          .thenAnswer((_) async => CheckoutResult(job: JobModel.fromJson(escrowJson), payment: const PaymentResult(PaymentOutcome.completed)));
      final controller = create();
      await tester.pump();
      clearInteractions(jobs);

      final future = controller.payNow(awaiting);
      expect(controller.payingJobId.value, awaiting.id);
      await future;
      await pumpTransitions(tester);

      verify(() => checkout.payJob(awaiting)).called(1);
      verify(() => jobs.list(page: 1, statuses: null)).called(1);
      expect(find.text('Payment received. The money is held safely in escrow.'), findsOneWidget);
      expect(find.text('Paid'), findsOneWidget);
      expect(controller.payingJobId.value, isNull);
      await settleSnackbars(tester);
    });

    testWidgets('cancelled → info snackbar, no refresh', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      when(() => checkout.payJob(any()))
          .thenAnswer((_) async => CheckoutResult(job: awaiting, payment: const PaymentResult(PaymentOutcome.cancelled)));
      final controller = create();
      await tester.pump();
      clearInteractions(jobs);

      await controller.payNow(awaiting);
      await pumpTransitions(tester);

      verifyNever(() => jobs.list(page: any(named: 'page'), statuses: any(named: 'statuses')));
      expect(find.text('Payment cancelled. You can pay later from Activity.'), findsOneWidget);
      expect(controller.payingJobId.value, isNull);
      await settleSnackbars(tester);
    });

    testWidgets('failed → error snackbar with the reason', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      when(() => checkout.payJob(any())).thenAnswer(
          (_) async => CheckoutResult(job: awaiting, payment: const PaymentResult(PaymentOutcome.failed, 'Card declined')));
      final controller = create();
      await tester.pump();

      await controller.payNow(awaiting);
      await pumpTransitions(tester);

      expect(find.text('Card declined'), findsOneWidget);
      expect(find.text('Payment failed'), findsOneWidget);
      expect(controller.payingJobId.value, isNull);
      await settleSnackbars(tester);
    });

    testWidgets('failed without a reason → default message', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      when(() => checkout.payJob(any()))
          .thenAnswer((_) async => CheckoutResult(job: awaiting, payment: const PaymentResult(PaymentOutcome.failed)));
      final controller = create();
      await tester.pump();

      await controller.payNow(awaiting);
      await pumpTransitions(tester);

      expect(find.text('Payment failed. Please try again.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    test('ignored while another payment is running', () async {
      final controller = create();
      controller.payingJobId.value = 'other';

      await controller.payNow(awaiting);

      verifyZeroInteractions(checkout);
    });
  });

  testWidgets('openJob → WORK_DETAILS with the job id, refreshes on return', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final controller = create();
    await tester.pump();
    clearInteractions(jobs);

    final future = controller.openJob(awaiting);
    await pumpTransitions(tester);
    expect(Get.currentRoute, Routes.WORK_DETAILS);
    expect(Get.arguments, {'jobId': awaiting.id});

    Get.back();
    await pumpTransitions(tester);
    await future;
    await tester.pump();

    verify(() => jobs.list(page: 1, statuses: null)).called(1);
  });
}
