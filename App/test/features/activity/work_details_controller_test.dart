import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/link_service.dart';
import 'package:topackubilay/core/services/payment_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/models/review_models.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/features/activity/controllers/work_details_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import '../home/lifecycle_support.dart';

void main() {
  late MockJobRepository jobs;
  late MockReviewRepository reviews;
  late MockSocketService socket;
  late MockJobCheckout checkout;
  late MockLinkService links;
  late StreamController<JsonMap> jobStream;

  final awaiting = JobModel.fromJson(loadFixtureMap('job_awaiting_payment'));
  final escrow = JobModel.fromJson(loadFixtureMap('job_escrow_funded'));
  final completed = JobModel.fromJson(loadFixtureMap('job_completed'));
  final invoice = InvoiceModel.fromJson(loadFixtureMap('invoice'));
  final review = ReviewModel.fromJson(loadFixtureMap('review'));
  final jobId = awaiting.id;

  setUpAll(() {
    registerFallbacks();
    registerFallbackValue(awaiting);
  });

  setUp(() {
    Get.testMode = true;
    Get.routing.args = {'jobId': jobId};
    jobs = MockJobRepository();
    reviews = MockReviewRepository();
    socket = withLifecycle(MockSocketService());
    checkout = MockJobCheckout();
    links = withLifecycle(MockLinkService());
    jobStream = StreamController<JsonMap>.broadcast();
    when(() => socket.onJobUpdated).thenAnswer((_) => jobStream.stream);
    when(() => jobs.get(any())).thenAnswer((_) async => awaiting);
    Get.put<JobRepository>(jobs);
    Get.put<ReviewRepository>(reviews);
    Get.put<SocketService>(socket);
    Get.put<JobCheckout>(checkout);
    Get.put<LinkService>(links);
  });

  tearDown(() async {
    await jobStream.close();
    Get.reset();
  });

  WorkDetailsController create() => Get.put(WorkDetailsController());

  /// Opens WORK_DETAILS in the harness (so Get.back / dialogs work) and creates the controller.
  Future<WorkDetailsController> open(WidgetTester tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    Get.toNamed(Routes.WORK_DETAILS, arguments: {'jobId': jobId});
    await pumpTransitions(tester);
    final controller = create();
    await tester.pump();
    return controller;
  }

  group('load', () {
    test('success', () async {
      final controller = create();
      expect(controller.state.isLoading, isTrue);
      await pumpEventQueue();

      expect(controller.jobId, jobId);
      expect(controller.state.isSuccess, isTrue);
      expect(controller.job.value?.status, JobStatus.awaitingPayment);
      verify(() => jobs.get(jobId)).called(1);
    });

    test('missing jobId → error, nothing loaded', () async {
      Get.routing.args = null;
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isError, isTrue);
      expect(controller.state.errorMessage.value, 'This job could not be found.');
      verifyZeroInteractions(jobs);
    });

    test('error', () async {
      when(() => jobs.get(any())).thenThrow(const ApiException('Job not found', statusCode: 404));
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isError, isTrue);
      expect(controller.state.errorMessage.value, 'Job not found');
    });

    test('socket update for this job reloads silently; other jobs are ignored', () async {
      final controller = create();
      await pumpEventQueue();
      when(() => jobs.get(any())).thenAnswer((_) async => escrow);

      jobStream.add({'jobId': 'someone-else'});
      jobStream.add({
        'job': {'id': 'another'},
      });
      await pumpEventQueue();
      verify(() => jobs.get(jobId)).called(1);

      jobStream.add({'jobId': jobId});
      await pumpEventQueue();
      verify(() => jobs.get(jobId)).called(1);
      expect(controller.job.value?.status, JobStatus.escrowFunded);

      jobStream.add({
        'job': {'id': jobId},
      });
      await pumpEventQueue();
      verify(() => jobs.get(jobId)).called(1);
      expect(controller.state.isSuccess, isTrue);
    });
  });

  group('pay', () {
    testWidgets('paid → success snackbar, job reloaded', (tester) async {
      final controller = await open(tester);
      when(() => checkout.payJob(any()))
          .thenAnswer((_) async => CheckoutResult(job: awaiting, payment: const PaymentResult(PaymentOutcome.completed)));
      when(() => jobs.get(any())).thenAnswer((_) async => escrow);

      final future = controller.pay();
      expect(controller.isPaying.value, isTrue);
      await future;
      await pumpTransitions(tester);

      verify(() => checkout.payJob(any(that: isA<JobModel>().having((j) => j.id, 'id', jobId)))).called(1);
      expect(controller.job.value?.status, JobStatus.escrowFunded);
      expect(controller.isPaying.value, isFalse);
      expect(find.text('Payment received. The money is held safely in escrow.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('cancelled → info snackbar, no reload', (tester) async {
      final controller = await open(tester);
      when(() => checkout.payJob(any()))
          .thenAnswer((_) async => CheckoutResult(job: awaiting, payment: const PaymentResult(PaymentOutcome.cancelled)));
      clearInteractions(jobs);

      await controller.pay();
      await pumpTransitions(tester);

      verifyNever(() => jobs.get(any()));
      expect(find.text('Payment cancelled. You can pay later from Activity.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('failed → error snackbar with the reason', (tester) async {
      final controller = await open(tester);
      when(() => checkout.payJob(any())).thenAnswer(
          (_) async => CheckoutResult(job: awaiting, payment: const PaymentResult(PaymentOutcome.failed, 'Job already paid')));

      await controller.pay();
      await pumpTransitions(tester);

      expect(find.text('Job already paid'), findsOneWidget);
      expect(find.text('Payment failed'), findsOneWidget);
      expect(controller.isPaying.value, isFalse);
      await settleSnackbars(tester);
    });

    test('does nothing before the job is loaded or while paying', () async {
      when(() => jobs.get(any())).thenAnswer((_) => Completer<JobModel>().future);
      final controller = create();
      await controller.pay();
      controller.job.value = awaiting;
      controller.isPaying.value = true;
      await controller.pay();

      verifyZeroInteractions(checkout);
    });
  });

  group('cancel', () {
    testWidgets('confirmed → job cancelled and success snackbar', (tester) async {
      final controller = await open(tester);
      final cancelled = JobModel.fromJson({...loadFixtureMap('job_awaiting_payment'), 'status': JobStatus.cancelled});
      when(() => jobs.cancel(jobId)).thenAnswer((_) async => cancelled);

      final future = controller.cancel();
      await pumpTransitions(tester);
      expect(find.text('Cancel this job?'), findsOneWidget);
      await tester.tap(find.text('Cancel job'));
      await pumpTransitions(tester);
      await future;
      await pumpTransitions(tester);

      verify(() => jobs.cancel(jobId)).called(1);
      expect(controller.job.value?.status, JobStatus.cancelled);
      expect(controller.isCancelling.value, isFalse);
      expect(find.text('The job was cancelled.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('"Keep" → nothing happens', (tester) async {
      final controller = await open(tester);

      final future = controller.cancel();
      await pumpTransitions(tester);
      await tester.tap(find.text('Keep'));
      await pumpTransitions(tester);
      await future;

      verifyNever(() => jobs.cancel(any()));
      expect(Get.currentRoute, Routes.WORK_DETAILS);
    });

    testWidgets('server error → error snackbar', (tester) async {
      final controller = await open(tester);
      when(() => jobs.cancel(jobId)).thenThrow(const ApiException('Job can no longer be cancelled', statusCode: 409));

      final future = controller.cancel();
      await pumpTransitions(tester);
      await tester.tap(find.text('Cancel job'));
      await pumpTransitions(tester);
      await future;
      await pumpTransitions(tester);

      expect(find.text('Job can no longer be cancelled'), findsOneWidget);
      expect(controller.job.value?.status, JobStatus.awaitingPayment);
      expect(controller.isCancelling.value, isFalse);
      await settleSnackbars(tester);
    });
  });

  group('invoice', () {
    testWidgets('opens the invoice url', (tester) async {
      final controller = await open(tester);
      when(() => jobs.invoice(jobId)).thenAnswer((_) async => invoice);
      when(() => links.openUrl(any())).thenAnswer((_) async => true);

      await controller.openInvoice();
      await pumpTransitions(tester);

      verify(() => links.openUrl(invoice.url)).called(1);
      expect(controller.isLoadingInvoice.value, isFalse);
      expect(find.text('Could not open the invoice.'), findsNothing);
    });

    testWidgets('url could not be opened → error snackbar', (tester) async {
      final controller = await open(tester);
      when(() => jobs.invoice(jobId)).thenAnswer((_) async => invoice);
      when(() => links.openUrl(any())).thenAnswer((_) async => false);

      await controller.openInvoice();
      await pumpTransitions(tester);

      expect(find.text('Could not open the invoice.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('invoice not available → server message', (tester) async {
      final controller = await open(tester);
      when(() => jobs.invoice(jobId)).thenThrow(const ApiException('Invoice not ready', statusCode: 404));

      await controller.openInvoice();
      await pumpTransitions(tester);

      expect(find.text('Invoice not ready'), findsOneWidget);
      expect(controller.isLoadingInvoice.value, isFalse);
      verifyNever(() => links.openUrl(any()));
      await settleSnackbars(tester);
    });
  });

  group('review', () {
    testWidgets('saved → true, trimmed text, snackbar, job reloaded', (tester) async {
      final controller = await open(tester);
      when(() => reviews.create(jobId: any(named: 'jobId'), rating: any(named: 'rating'), text: any(named: 'text')))
          .thenAnswer((_) async => review);
      when(() => jobs.get(any())).thenAnswer((_) async => completed);

      final saved = await controller.submitReview(4, '  Great work  ');
      await pumpTransitions(tester);

      expect(saved, isTrue);
      verify(() => reviews.create(jobId: jobId, rating: 4, text: 'Great work')).called(1);
      expect(find.text('Thanks for your review!'), findsOneWidget);
      expect(controller.job.value?.status, JobStatus.completed);
      await settleSnackbars(tester);
    });

    testWidgets('error → false and the server message', (tester) async {
      final controller = await open(tester);
      when(() => reviews.create(jobId: any(named: 'jobId'), rating: any(named: 'rating'), text: any(named: 'text')))
          .thenThrow(const ApiException('You already reviewed this job', statusCode: 409));

      final saved = await controller.submitReview(5, 'ok');
      await pumpTransitions(tester);

      expect(saved, isFalse);
      expect(find.text('You already reviewed this job'), findsOneWidget);
      await settleSnackbars(tester);
    });
  });

  group('navigation', () {
    testWidgets('reviewEvidence → TASK_EVIDENCE; reloads when it pops with true', (tester) async {
      final controller = await open(tester);
      clearInteractions(jobs);

      final future = controller.reviewEvidence();
      await pumpTransitions(tester);
      expect(Get.currentRoute, Routes.TASK_EVIDENCE);
      expect(Get.arguments, {'jobId': jobId});

      Get.back(result: true);
      await pumpTransitions(tester);
      await future;

      expect(Get.currentRoute, Routes.WORK_DETAILS);
      verify(() => jobs.get(jobId)).called(1);
    });

    testWidgets('reviewEvidence popped without a result → no reload', (tester) async {
      final controller = await open(tester);
      clearInteractions(jobs);

      final future = controller.reviewEvidence();
      await pumpTransitions(tester);
      Get.back();
      await pumpTransitions(tester);
      await future;

      verifyNever(() => jobs.get(any()));
    });

    testWidgets('openChat → CHAT_CONVERSATION with the conversation and contractor name', (tester) async {
      final controller = await open(tester);

      controller.openChat();
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
      expect(Get.arguments, {'conversationId': awaiting.conversationId, 'title': awaiting.contractor!.name});
    });

    testWidgets('openChat without a conversation does nothing', (tester) async {
      final noChat = {...loadFixtureMap('job_awaiting_payment')}..remove('conversationId');
      when(() => jobs.get(any())).thenAnswer((_) async => JobModel.fromJson(noChat));
      final controller = await open(tester);

      controller.openChat();
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.WORK_DETAILS);
    });
  });
}
