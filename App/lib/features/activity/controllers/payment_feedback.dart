import '../../../app/flows/job_checkout.dart';
import '../../../core/utils/helpers.dart';

/// Snackbar for the outcome of a PaymentSheet (+ server confirmation).
void showPaymentOutcome(CheckoutResult result) {
  final payment = result.payment;
  if (payment.isCompleted && !result.isConfirmed) {
    Helpers.showInfo('Payment received. Stripe is confirming it; your job will update in a moment.', title: 'Processing');
  } else if (payment.isCompleted) {
    Helpers.showSuccess(
      'Payment received. The money is held safely in escrow.',
      title: 'Paid',
    );
  } else if (payment.isCancelled) {
    Helpers.showInfo('Payment cancelled. You can pay later from Activity.');
  } else {
    Helpers.showError(
      payment.message ?? 'Payment failed. Please try again.',
      title: 'Payment failed',
    );
  }
}
