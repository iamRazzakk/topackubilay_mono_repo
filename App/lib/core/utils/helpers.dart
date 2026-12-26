import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../app/routes/app_routes.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../l10n/l10n.dart';
import '../network/api_exception.dart';

enum _Tone { success, error, info }

/// Snackbars. Controllers call these instead of `Get.snackbar`.
///
/// Style (as in Instagram / Facebook): a compact dark pill floating at the
/// bottom, a small status icon, one or two lines of text, an optional action
/// ("Retry", "View") and swipe to dismiss. A bold [title] is shown only when a
/// screen passes one ("Payment failed"); generic labels are left out.
class Helpers {
  Helpers._();

  static void showSuccess(String message, {String? title, String? actionLabel, VoidCallback? onAction}) =>
      _show(_Tone.success, message, title: title, actionLabel: actionLabel, onAction: onAction);

  static void showError(String message, {String? title, String? actionLabel, VoidCallback? onAction}) =>
      _show(_Tone.error, message, title: title, actionLabel: actionLabel, onAction: onAction);

  static void showInfo(String message, {String? title, String? actionLabel, VoidCallback? onAction}) =>
      _show(_Tone.info, message, title: title, actionLabel: actionLabel, onAction: onAction);

  /// Shows the server message (or "No connection" for network errors).
  static void showApiError(Object error, {String? actionLabel, VoidCallback? onAction}) {
    if (error is ApiException) {
      showError(
        error.isNetwork ? AppStrings.noInternet : error.message,
        title: error.isNetwork ? l10n.coreNoConnectionTitle : null,
        actionLabel: actionLabel,
        onAction: onAction,
      );
    } else {
      showError(AppStrings.genericError, actionLabel: actionLabel, onAction: onAction);
    }
  }

  static (Color, IconData) _style(_Tone tone) => switch (tone) {
        _Tone.success => (AppColors.success, Icons.check_circle_rounded),
        _Tone.error => (AppColors.danger, Icons.error_rounded),
        _Tone.info => (AppColors.info, Icons.info_rounded),
      };

  static void _show(_Tone tone, String message, {String? title, String? actionLabel, VoidCallback? onAction}) {
    if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
    final (accent, icon) = _style(tone);
    final isDark = Get.isDarkMode;
    // Above the bottom navigation bar on the main tabs.
    final bottom = Get.currentRoute == Routes.MAIN ? 88.0 : 16.0;
    if (tone == _Tone.error) HapticFeedback.lightImpact();

    Get.showSnackbar(GetSnackBar(
      snackPosition: SnackPosition.BOTTOM,
      snackStyle: SnackStyle.FLOATING,
      backgroundColor: isDark ? AppColors.snackbarDark : AppColors.snackbar,
      borderRadius: 14,
      margin: EdgeInsets.fromLTRB(16, 0, 16, bottom),
      padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
      boxShadows: [
        BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 16, offset: const Offset(0, 4)),
      ],
      duration: Duration(milliseconds: tone == _Tone.error ? 4000 : 3000),
      animationDuration: const Duration(milliseconds: 280),
      forwardAnimationCurve: Curves.easeOutCubic,
      reverseAnimationCurve: Curves.easeInCubic,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
      shouldIconPulse: false,
      icon: Padding(
        padding: const EdgeInsetsDirectional.only(start: 2),
        child: Icon(icon, color: accent, size: 22),
      ),
      titleText: title == null || title.isEmpty
          ? null
          : Text(
              title,
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700, height: 1.25),
            ),
      messageText: Text(
        message,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: Colors.white.withValues(alpha: title == null ? 1 : 0.85),
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          height: 1.3,
        ),
      ),
      mainButton: actionLabel == null
          ? null
          : TextButton(
              onPressed: () {
                if (Get.isSnackbarOpen) Get.closeCurrentSnackbar();
                onAction?.call();
              },
              style: TextButton.styleFrom(
                foregroundColor: AppColors.snackbarAction,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                // Builds on the theme's button style, so the app font is kept.
                textStyle: (Get.theme.textTheme.labelLarge ?? const TextStyle())
                    .copyWith(fontSize: 13.5, fontWeight: FontWeight.w700),
              ),
              child: Text(actionLabel),
            ),
    ));
  }

  static void hideKeyboard() => FocusManager.instance.primaryFocus?.unfocus();
}
