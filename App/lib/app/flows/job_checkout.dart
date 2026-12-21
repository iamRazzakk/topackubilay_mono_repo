import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/services/payment_service.dart';
import '../../data/models/job_model.dart';
import '../../data/repositories/job_repository.dart';

/// What happened after accept / pay. The job may exist even when payment did not finish.
class CheckoutResult {
  const CheckoutResult({required this.payment, this.job});

  final JobModel? job;
  final PaymentResult payment;

  bool get isPaid => payment.isCompleted;
}

/// Accept a Devis and pay it (PaymentSheet), or pay a job still awaiting payment.
/// Shared by planner offers, chat Devis cards and the activity tab.
class JobCheckout {
  JobCheckout(this._jobs, this._payments);

  final JobRepository _jobs;
  final PaymentService _payments;

  /// Throws [ApiException] when the accept itself fails.
  Future<CheckoutResult> acceptAndPay(String quotationId, {String? idempotencyKey}) async {
    final accepted = await _jobs.acceptQuotation(quotationId, idempotencyKey: idempotencyKey ?? ApiClient.newIdempotencyKey());
    final params = accepted.payment;
    if (params == null) {
      return CheckoutResult(
        job: accepted.job,
        payment: PaymentResult(PaymentOutcome.failed, accepted.paymentError ?? 'Payment could not be started. Try again from the job.'),
      );
    }
    return CheckoutResult(job: accepted.job, payment: await _present(params));
  }

  /// Pays a job awaiting payment. Never throws: server errors become a failed result.
  Future<CheckoutResult> payJob(JobModel job, {String? idempotencyKey}) async {
    try {
      final params = await _jobs.payment(job.id, idempotencyKey: idempotencyKey ?? ApiClient.newIdempotencyKey());
      return CheckoutResult(job: job, payment: await _present(params));
    } on ApiException catch (error) {
      return CheckoutResult(job: job, payment: PaymentResult(PaymentOutcome.failed, error.message));
    }
  }

  Future<PaymentResult> _present(PaymentSheetParams params) => _payments.present(PaymentSheetRequest(
        clientSecret: params.clientSecret,
        publishableKey: params.publishableKey,
        customerId: params.customerId,
        ephemeralKey: params.ephemeralKey,
      ));
}
