import 'dart:async';

import 'package:get/get.dart';

import '../../../app/flows/job_checkout.dart';
import '../../../app/routes/app_routes.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/api_response.dart';
import '../../../core/services/socket_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/paged_list.dart';
import '../../../core/utils/view_state.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../data/models/asset_model.dart';
import '../../../data/repositories/asset_repository.dart';

/// Customer "Planner" tab: assets and the offers (Devis) received on them. No route arguments.
class PlannerController extends GetxController {
  final AssetRepository _assets = Get.find<AssetRepository>();
  final SocketService _socket = Get.find<SocketService>();

  late final PagedList<AssetModel> assets = PagedList(
    (page) => _assets.list(page: page),
  );

  /// Offers of the asset open in the bottom sheet.
  final ViewState offersState = ViewState();
  final RxList<AssetOffer> offers = <AssetOffer>[].obs;
  final RxnString acceptingQuotationId = RxnString();
  final RxBool isDeleting = false.obs;
  String? _openAssetId;
  StreamSubscription<JsonMap>? _quotationSub;

  @override
  void onInit() {
    super.onInit();
    assets.refresh();
    _quotationSub = _socket.onQuotationUpdated.listen((_) {
      assets.refresh(silent: true);
      final id = _openAssetId;
      if (id != null) loadOffers(id, silent: true);
    });
  }

  @override
  void onClose() {
    _quotationSub?.cancel();
    super.onClose();
  }

  Future<void> addAsset() async {
    final result = await Get.toNamed(Routes.ASSET_FORM);
    if (result == true) await assets.refresh(silent: true);
  }

  /// Called when the asset sheet opens / closes.
  void openAsset(AssetModel asset) {
    _openAssetId = asset.id;
    offers.clear();
    loadOffers(asset.id);
  }

  void closeAsset() => _openAssetId = null;

  Future<void> loadOffers(String assetId, {bool silent = false}) =>
      offersState.run(() async {
        final result = await _assets.offers(assetId);
        if (_openAssetId == assetId) offers.assignAll(result);
        return result.isEmpty;
      }, silent: silent);

  Future<void> acceptAndPay(AssetOffer offer) async {
    if (acceptingQuotationId.value != null) return;
    acceptingQuotationId.value = offer.quotation.id;
    try {
      final result = await Get.find<JobCheckout>().acceptAndPay(
        offer.quotation.id,
      );
      if (Get.isBottomSheetOpen ?? false) Get.back();
      _showPayment(result);
      await assets.refresh(silent: true);
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      acceptingQuotationId.value = null;
    }
  }

  void _showPayment(CheckoutResult result) {
    final payment = result.payment;
    if (payment.isCompleted && !result.isConfirmed) {
      Helpers.showInfo('Payment received. Stripe is confirming it; your job will update in a moment.');
    } else if (payment.isCompleted) {
      Helpers.showSuccess(
        'Offer accepted and paid. The money is held in escrow until you validate the work.',
        title: 'Paid',
      );
    } else if (payment.isCancelled) {
      Helpers.showInfo(
        'Offer accepted. Payment was cancelled; you can pay later from Activity.',
      );
    } else {
      Helpers.showError(
        payment.message ?? 'Payment failed. You can retry from Activity.',
        title: 'Payment failed',
      );
    }
  }

  void chat(AssetOffer offer) {
    final conversationId = offer.quotation.conversationId;
    if (conversationId == null) {
      Helpers.showInfo('No conversation is linked to this offer.');
      return;
    }
    Get.toNamed(
      Routes.CHAT_CONVERSATION,
      arguments: {
        'conversationId': conversationId,
        'title': offer.provider.name,
      },
    );
  }

  Future<void> edit(AssetModel asset) async {
    if (Get.isBottomSheetOpen ?? false) Get.back();
    final result = await Get.toNamed(
      Routes.ASSET_FORM,
      arguments: {'asset': asset},
    );
    if (result == true) await assets.refresh(silent: true);
  }

  Future<void> delete(AssetModel asset) async {
    final confirmed = await showConfirmDialog(
      title: 'Delete asset?',
      message: '"${asset.name}" and its open requests will be removed.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed) return;
    isDeleting.value = true;
    try {
      await _assets.delete(asset.id);
      if (Get.isBottomSheetOpen ?? false) Get.back();
      assets.removeWhere((item) => item.id == asset.id);
      Helpers.showSuccess('Asset deleted.');
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isDeleting.value = false;
    }
  }
}
