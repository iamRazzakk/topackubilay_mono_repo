import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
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
///
/// Onboarding opens Stripe in the browser; when the technician comes back
/// (`belwork://connect` or the app switcher) the status is reloaded.
class EarningsController extends GetxController with WidgetsBindingObserver {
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

  /// Set while the technician is away in Stripe's onboarding page.
  bool _awaitingOnboarding = false;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    loadSummary();
    payouts.refresh();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _awaitingOnboarding) {
      _awaitingOnboarding = false;
      refreshAll();
    }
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
        Helpers.showError(l10n.profilePayoutSetupFailed);
        return;
      }
      _awaitingOnboarding = await _links.openUrl(url);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isOpeningOnboarding.value = false;
    }
  }

  Future<void> withdraw() async {
    final confirmed = await showConfirmDialog(
      title: l10n.profileWithdrawTitle,
      message: l10n.profileWithdrawMessage(
        Formatters.euro(summary.value.pending),
      ),
      confirmLabel: l10n.profileWithdrawConfirm,
      cancelLabel: l10n.commonCancel,
    );
    if (!confirmed) return;
    isWithdrawing.value = true;
    try {
      await _earnings.withdraw();
      Helpers.showSuccess(l10n.profileWithdrawSuccess);
      await refreshAll();
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isWithdrawing.value = false;
    }
  }
}
