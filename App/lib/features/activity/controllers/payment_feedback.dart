import '../../../app/flows/job_checkout.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/helpers.dart';

/// Snackbar for the outcome of a PaymentSheet (+ server confirmation).
void showPaymentOutcome(CheckoutResult result) {
  final payment = result.payment;
  if (payment.isCompleted && !result.isConfirmed) {
    Helpers.showInfo(
      l10n.activityPaymentProcessingMessage,
      title: l10n.activityPaymentProcessingTitle,
    );
  } else if (payment.isCompleted) {
    Helpers.showSuccess(
      l10n.activityPaymentPaidMessage,
      title: l10n.activityPaymentPaidTitle,
    );
  } else if (payment.isCancelled) {
    Helpers.showInfo(l10n.activityPaymentCancelled);
  } else {
    Helpers.showError(
      payment.message ?? l10n.activityPaymentFailedMessage,
      title: l10n.activityPaymentFailedTitle,
    );
  }
}
