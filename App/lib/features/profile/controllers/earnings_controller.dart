import 'package:get/get.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/services/link_service.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/paged_list.dart';
import '../../../core/utils/view_state.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/earnings_models.dart';
import '../../../data/repositories/earnings_repository.dart';

/// Technician earnings, Stripe Connect payouts and payout history. No route arguments.
class EarningsController extends GetxController {
  final EarningsRepository _earnings = Get.find<EarningsRepository>();
  final LinkService _links = Get.find<LinkService>();

  final ViewState summaryState = ViewState();
  final Rx<EarningsSummary> summary = const EarningsSummary().obs;
  final Rx<ConnectStatus> connect = const ConnectStatus().obs;
  late final PagedList<PayoutModel> payouts = PagedList(
    (page) => _earnings.payouts(page: page),
  );

  final RxBool isOpeningOnboarding = false.obs;
  final RxBool isWithdrawing = false.obs;

  bool get payoutsEnabled =>
      connect.value.payoutsEnabled || summary.value.payoutsEnabled;
  bool get canWithdraw => payoutsEnabled && summary.value.pending > 0;

  @override
  void onInit() {
    super.onInit();
    loadSummary();
    payouts.refresh();
  }

  Future<void> loadSummary({bool refresh = false}) =>
      summaryState.run(() async {
        final results = await Future.wait([
          _earnings.summary(),
          _earnings.connectStatus(),
        ]);
        summary.value = results[0] as EarningsSummary;
        connect.value = results[1] as ConnectStatus;
        return false;
      }, silent: refresh);

  Future<void> refreshAll() =>
      Future.wait([loadSummary(refresh: true), payouts.refresh(silent: true)]);

  Future<void> setUpPayouts() async {
    isOpeningOnboarding.value = true;
    try {
      final url = await _earnings.onboardingLink();
      if (url.isEmpty) {
        Helpers.showError('Could not start payout setup. Please try again.');
        return;
      }
      await _links.openUrl(url);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isOpeningOnboarding.value = false;
    }
  }

  Future<void> withdraw() async {
    final confirmed = await showConfirmDialog(
      title: 'Withdraw earnings',
      message:
          'Transfer ${Formatters.euro(summary.value.pending)} to your payout account?',
      confirmLabel: 'Withdraw',
    );
    if (!confirmed) return;
    isWithdrawing.value = true;
    try {
      await _earnings.withdraw();
      Helpers.showSuccess('Withdrawal requested');
      await refreshAll();
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isWithdrawing.value = false;
    }
  }
}
