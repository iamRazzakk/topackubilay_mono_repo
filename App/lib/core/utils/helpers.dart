import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../network/api_exception.dart';

/// Snackbars. Controllers call these instead of `Get.snackbar`.
class Helpers {
  Helpers._();

  static void showSuccess(String message, {String title = 'Success'}) =>
      _show(title, message, AppColors.success, Icons.check_circle_rounded);

  static void showError(String message, {String title = 'Error'}) =>
      _show(title, message, AppColors.danger, Icons.error_rounded);

  static void showInfo(String message, {String title = 'Info'}) =>
      _show(title, message, AppColors.info, Icons.info_rounded);

  /// Shows the server message (or "No connection" for network errors).
  static void showApiError(Object error) {
    if (error is ApiException) {
      showError(error.isNetwork ? AppStrings.noInternet : error.message, title: error.isNetwork ? 'No connection' : 'Error');
    } else {
      showError(AppStrings.genericError);
    }
  }

  static void _show(String title, String message, Color color, IconData icon) {
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: color,
      colorText: Colors.white,
      icon: Icon(icon, color: Colors.white),
      margin: const EdgeInsets.all(12),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }

  static void hideKeyboard() => FocusManager.instance.primaryFocus?.unfocus();
}
