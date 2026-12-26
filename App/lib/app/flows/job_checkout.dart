import '../../core/network/api_client.dart';
import '../../core/network/api_exception.dart';
import '../../core/l10n/l10n.dart';
import '../../core/services/payment_service.dart';
import '../../data/models/job_model.dart';
import '../../data/repositories/job_repository.dart';

/// What happened after accept / pay. The job may exist even when payment did not finish.
class CheckoutResult {
  const CheckoutResult({required this.payment, this.job});

  /// After a completed payment: the job as the server sees it once the Stripe webhook landed.
  final JobModel? job;
  final PaymentResult payment;

  bool get isPaid => payment.isCompleted;

  /// The server has confirmed the payment (webhook processed, escrow funded).
  bool get isConfirmed => isPaid && job != null && !job!.isAwaitingPayment;
}

/// Accept a Devis and pay it (PaymentSheet), or pay a job still awaiting payment.
/// Shared by planner offers, chat Devis cards and the activity tab.
///
/// The PaymentSheet only says the card was charged; the job becomes ESCROW_FUNDED
/// when the backend processes Stripe's `payment_intent.succeeded` webhook, a moment
/// later. After a completed sheet the job is re-read until the server confirms
/// (the `job:updated` socket event covers anything slower).
class JobCheckout {
  JobCheckout(
    this._jobs,
    this._payments, {
    this.confirmInterval = const Duration(milliseconds: 1500),
    this.confirmAttempts = 8,
  });

  final JobRepository _jobs;
  final PaymentService _payments;
  final Duration confirmInterval;
  final int confirmAttempts;

  /// Throws [ApiException] when the accept itself fails.
  Future<CheckoutResult> acceptAndPay(String quotationId, {String? idempotencyKey}) async {
    final accepted = await _jobs.acceptQuotation(quotationId, idempotencyKey: idempotencyKey ?? ApiClient.newIdempotencyKey());
    final params = accepted.payment;
    if (params == null) {
      return CheckoutResult(
        job: accepted.job,
        payment: PaymentResult(PaymentOutcome.failed, accepted.paymentError ?? l10n.corePaymentNotStarted),
      );
    }
    return _finish(accepted.job, await _present(params));
  }

  /// Pays a job awaiting payment. Never throws: server errors become a failed result.
  Future<CheckoutResult> payJob(JobModel job, {String? idempotencyKey}) async {
    try {
      final params = await _jobs.payment(job.id, idempotencyKey: idempotencyKey ?? ApiClient.newIdempotencyKey());
      return await _finish(job, await _present(params));
    } on ApiException catch (error) {
      return CheckoutResult(job: job, payment: PaymentResult(PaymentOutcome.failed, error.message));
    }
  }

  Future<CheckoutResult> _finish(JobModel job, PaymentResult payment) async {
    if (!payment.isCompleted) return CheckoutResult(job: job, payment: payment);
    return CheckoutResult(job: await _awaitConfirmation(job), payment: payment);
  }

  /// Re-reads the job until it leaves AWAITING_PAYMENT, or gives up and returns the last copy.
  Future<JobModel> _awaitConfirmation(JobModel job) async {
    var latest = job;
    for (var attempt = 0; attempt < confirmAttempts; attempt++) {
      await Future<void>.delayed(confirmInterval);
      try {
        latest = await _jobs.get(job.id);
      } on ApiException {
        continue;
      }
      if (!latest.isAwaitingPayment) break;
    }
    return latest;
  }

  Future<PaymentResult> _present(PaymentSheetParams params) => _payments.present(PaymentSheetRequest(
        clientSecret: params.clientSecret,
        publishableKey: params.publishableKey,
        customerId: params.customerId,
        ephemeralKey: params.ephemeralKey,
      ));
}
