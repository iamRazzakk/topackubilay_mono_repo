import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

import '../config/app_config.dart';
import '../constants/app_colors.dart';

/// What the PaymentSheet needs (from `POST /jobs/:id/payment` or quotation accept).
class PaymentSheetRequest {
  const PaymentSheetRequest({required this.clientSecret, this.publishableKey, this.customerId, this.ephemeralKey});

  final String clientSecret;
  final String? publishableKey;
  final String? customerId;
  final String? ephemeralKey;
}

enum PaymentOutcome { completed, cancelled, failed }

class PaymentResult {
  const PaymentResult(this.outcome, [this.message]);

  final PaymentOutcome outcome;
  final String? message;

  bool get isCompleted => outcome == PaymentOutcome.completed;
  bool get isCancelled => outcome == PaymentOutcome.cancelled;
  bool get isFailed => outcome == PaymentOutcome.failed;
}

/// Presents a payment UI. The backend creates the PaymentIntent; the app never marks a job paid itself.
abstract class PaymentService {
  Future<PaymentResult> present(PaymentSheetRequest request);
}

/// Stripe PaymentSheet (card, Bancontact).
class StripePaymentService implements PaymentService {
  String? _configuredKey;

  @override
  Future<PaymentResult> present(PaymentSheetRequest request) async {
    final key = (request.publishableKey?.isNotEmpty ?? false) ? request.publishableKey! : AppConfig.stripePublishableKey;
    if (key.isEmpty || request.clientSecret.isEmpty) {
      return const PaymentResult(PaymentOutcome.failed, 'Payments are not configured yet. Please try again later.');
    }
    try {
      if (_configuredKey != key) {
        Stripe.publishableKey = key;
        await Stripe.instance.applySettings();
        _configuredKey = key;
      }
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: request.clientSecret,
          merchantDisplayName: AppConfig.merchantDisplayName,
          customerId: request.customerId,
          customerEphemeralKeySecret: request.ephemeralKey,
          allowsDelayedPaymentMethods: true,
          appearance: const PaymentSheetAppearance(colors: PaymentSheetAppearanceColors(primary: AppColors.primary)),
        ),
      );
      await Stripe.instance.presentPaymentSheet();
      return const PaymentResult(PaymentOutcome.completed);
    } on StripeException catch (error) {
      if (error.error.code == FailureCode.Canceled) return const PaymentResult(PaymentOutcome.cancelled);
      return PaymentResult(PaymentOutcome.failed, error.error.localizedMessage ?? error.error.message ?? 'Payment failed.');
    } catch (error) {
      debugPrint('Payment error: $error');
      return const PaymentResult(PaymentOutcome.failed, 'Payment failed. Please try again.');
    }
  }
}
