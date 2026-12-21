import '../../../core/services/payment_service.dart';
import '../../../core/utils/helpers.dart';

/// Snackbar for the outcome of a PaymentSheet.
void showPaymentOutcome(PaymentResult payment) {
  if (payment.isCompleted) {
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
