import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/payment_service.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';

import '../helpers/fixtures.dart';

class MockJobRepository extends Mock implements JobRepository {}

class MockPaymentService extends Mock implements PaymentService {}

void main() {
  late MockJobRepository jobs;
  late MockPaymentService payments;
  late JobCheckout checkout;
  final job = JobModel.fromJson(loadFixtureMap('job_awaiting_payment'));
  final funded = JobModel.fromJson(loadFixtureMap('job_escrow_funded'));
  const params = PaymentSheetParams(clientSecret: 'pi_secret', amount: 487.6, publishableKey: 'pk_test');

  setUpAll(() => registerFallbackValue(const PaymentSheetRequest(clientSecret: '')));

  setUp(() {
    jobs = MockJobRepository();
    payments = MockPaymentService();
    checkout = JobCheckout(jobs, payments, confirmInterval: Duration.zero, confirmAttempts: 3);
  });

  test('accept then present the payment sheet', () async {
    when(() => jobs.acceptQuotation('q1', idempotencyKey: any(named: 'idempotencyKey')))
        .thenAnswer((_) async => AcceptQuotationResult(job: job, payment: params));
    when(() => payments.present(any())).thenAnswer((_) async => const PaymentResult(PaymentOutcome.completed));
    when(() => jobs.get(job.id)).thenAnswer((_) async => funded);

    final result = await checkout.acceptAndPay('q1', idempotencyKey: 'key-1');

    expect(result.isPaid, isTrue);
    expect(result.isConfirmed, isTrue);
    expect(result.job?.id, funded.id);
    verify(() => jobs.acceptQuotation('q1', idempotencyKey: 'key-1')).called(1);
    final request = verify(() => payments.present(captureAny())).captured.single as PaymentSheetRequest;
    expect(request.clientSecret, 'pi_secret');
    expect(request.publishableKey, 'pk_test');
  });

  test('accepted but payment could not start → job returned with the reason', () async {
    when(() => jobs.acceptQuotation('q1', idempotencyKey: any(named: 'idempotencyKey')))
        .thenAnswer((_) async => AcceptQuotationResult(job: job, paymentError: 'Payment could not be started.'));

    final result = await checkout.acceptAndPay('q1');

    expect(result.isPaid, isFalse);
    expect(result.job, isNotNull);
    expect(result.payment.message, 'Payment could not be started.');
    verifyZeroInteractions(payments);
  });

  test('accept failure throws ApiException', () async {
    when(() => jobs.acceptQuotation('q1', idempotencyKey: any(named: 'idempotencyKey')))
        .thenThrow(const ApiException('This quotation is no longer available', statusCode: 409));

    await expectLater(checkout.acceptAndPay('q1'), throwsA(isA<ApiException>()));
  });

  test('pay an existing job; cancel is reported as cancelled', () async {
    when(() => jobs.payment(job.id, idempotencyKey: any(named: 'idempotencyKey'))).thenAnswer((_) async => params);
    when(() => payments.present(any())).thenAnswer((_) async => const PaymentResult(PaymentOutcome.cancelled));

    final result = await checkout.payJob(job);

    expect(result.payment.isCancelled, isTrue);
  });

  test('pay fails on the server → failed with the server message', () async {
    when(() => jobs.payment(job.id, idempotencyKey: any(named: 'idempotencyKey'))).thenThrow(const ApiException('Job already paid', statusCode: 409));

    final result = await checkout.payJob(job);

    expect(result.payment.outcome, PaymentOutcome.failed);
    expect(result.payment.message, 'Job already paid');
  });

  group('waits for the Stripe webhook after a completed sheet', () {
    setUp(() {
      when(() => jobs.payment(job.id, idempotencyKey: any(named: 'idempotencyKey'))).thenAnswer((_) async => params);
      when(() => payments.present(any())).thenAnswer((_) async => const PaymentResult(PaymentOutcome.completed));
    });

    test('re-reads the job until it leaves AWAITING_PAYMENT', () async {
      final replies = [job, job, funded];
      when(() => jobs.get(job.id)).thenAnswer((_) async => replies.removeAt(0));

      final result = await checkout.payJob(job);

      expect(result.isConfirmed, isTrue);
      expect(result.job?.status, JobStatus.escrowFunded);
      verify(() => jobs.get(job.id)).called(3);
    });

    test('gives up after the attempts: paid but not confirmed', () async {
      when(() => jobs.get(job.id)).thenAnswer((_) async => job);

      final result = await checkout.payJob(job);

      expect(result.isPaid, isTrue);
      expect(result.isConfirmed, isFalse);
      verify(() => jobs.get(job.id)).called(3);
    });

    test('a failed re-read is retried, not thrown', () async {
      var calls = 0;
      when(() => jobs.get(job.id)).thenAnswer((_) async {
        if (calls++ == 0) throw const ApiException('Network error');
        return funded;
      });

      final result = await checkout.payJob(job);

      expect(result.isConfirmed, isTrue);
    });

    test('cancelled sheet → no re-read', () async {
      when(() => payments.present(any())).thenAnswer((_) async => const PaymentResult(PaymentOutcome.cancelled));

      await checkout.payJob(job);

      verifyNever(() => jobs.get(any()));
    });
  });
}
