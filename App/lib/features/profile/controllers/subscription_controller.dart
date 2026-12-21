import 'package:get/get.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/services/payment_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/view_state.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/subscription_models.dart';
import '../../../data/repositories/subscription_repository.dart';

/// Packages, my plan, subscribe (Stripe PaymentSheet) and cancel. No route arguments.
class SubscriptionController extends GetxController {
  final SubscriptionRepository _subscriptions =
      Get.find<SubscriptionRepository>();

  final ViewState state = ViewState();
  final RxList<SubscriptionPackage> packages = <SubscriptionPackage>[].obs;
  final Rxn<MySubscription> mine = Rxn<MySubscription>();

  /// packageId being checked out.
  final RxnString subscribingId = RxnString();
  final RxBool isCancelling = false.obs;

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load({bool refresh = false}) => state.run(() async {
    final results = await Future.wait([
      _subscriptions.packages(),
      _subscriptions.mine(),
    ]);
    packages.assignAll(results[0] as List<SubscriptionPackage>);
    mine.value = results[1] as MySubscription;
    return false;
  }, silent: refresh);

  bool isCurrent(SubscriptionPackage package) {
    final current = mine.value;
    if (current == null || current.packageId == null) return false;
    return current.packageId == package.id ||
        current.packageId == package.packageId;
  }

  Future<void> subscribe(SubscriptionPackage package) async {
    if (subscribingId.value != null) return;
    subscribingId.value = package.id;
    try {
      final checkout = await _subscriptions.checkout(package.id);
      final result = await Get.find<PaymentService>().present(
        PaymentSheetRequest(
          clientSecret: checkout.clientSecret,
          publishableKey: checkout.publishableKey,
          customerId: checkout.customerId,
          ephemeralKey: checkout.ephemeralKey,
        ),
      );
      if (result.isCompleted) {
        Helpers.showSuccess('You are now subscribed to ${package.name}');
        await load(refresh: true);
      } else if (result.isCancelled) {
        Helpers.showInfo('Payment cancelled');
      } else {
        Helpers.showError(
          result.message ?? 'Payment failed. Please try again.',
        );
      }
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      subscribingId.value = null;
    }
  }

  Future<void> cancel() async {
    final confirmed = await showConfirmDialog(
      title: 'Cancel subscription',
      message:
          'Your plan stays active until the end of the current period, then it will not renew.',
      confirmLabel: 'Cancel subscription',
      cancelLabel: 'Keep plan',
      destructive: true,
    );
    if (!confirmed) return;
    isCancelling.value = true;
    try {
      await _subscriptions.cancel();
      Helpers.showSuccess(
        'Your subscription will end at the end of the period',
      );
      await load(refresh: true);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isCancelling.value = false;
    }
  }
}
