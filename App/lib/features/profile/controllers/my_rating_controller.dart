import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/services/session_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/paged_list.dart';
import '../../../data/models/review_models.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/review_repository.dart';

/// Reviews about me + appeals. No route arguments.
class MyRatingController extends GetxController {
  final SessionService _session = Get.find<SessionService>();
  final ReviewRepository _reviews = Get.find<ReviewRepository>();

  late final PagedList<ReviewModel> reviews = PagedList(
    (page) => _reviews.mine(page: page),
  );

  // Appeal sheet state.
  final appealFormKey = GlobalKey<FormState>();
  final descriptionController = TextEditingController();
  final RxnString appealCategory = RxnString();
  final RxBool isSubmittingAppeal = false.obs;

  RatingSummary get rating =>
      _session.currentUser.value?.rating ?? const RatingSummary();

  @override
  void onInit() {
    super.onInit();
    reviews.refresh();
  }

  void prepareAppeal() {
    appealCategory.value = null;
    descriptionController.clear();
  }

  String? validateCategory(String? value) =>
      value == null ? l10n.profileChooseReason : null;

  String? validateDescription(String? value) =>
      (value ?? '').length > 1000 ? l10n.profileMaxChars(1000) : null;

  /// Returns true when the appeal was sent (the sheet then closes).
  Future<bool> submitAppeal(ReviewModel review) async {
    if (!appealFormKey.currentState!.validate()) return false;
    isSubmittingAppeal.value = true;
    try {
      await _reviews.appeal(
        review.id,
        category: appealCategory.value!,
        description: descriptionController.text.trim(),
      );
      Helpers.showSuccess(l10n.profileAppealSubmitted);
      reviews.refresh(silent: true);
      return true;
    } on ApiException catch (error) {
      Helpers.showApiError(error);
      return false;
    } finally {
      isSubmittingAppeal.value = false;
    }
  }

  @override
  void onClose() {
    descriptionController.dispose();
    super.onClose();
  }
}
