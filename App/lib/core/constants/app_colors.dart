import 'package:flutter/material.dart';

/// Belwork palette (same brand red as the web dashboard).
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFFAA1C41);
  static const Color primaryDark = Color(0xFF8C1736);
  static const Color primarySoft = Color(0xFFF8E3E9);

  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);
  static const Color info = Color(0xFF0EA5E9);

  static const Color background = Color(0xFFFDF9FA);
  static const Color surface = Colors.white;
  static const Color border = Color(0xFFE2E8F0);
  static const Color divider = Color(0xFFF1F5F9);

  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  static const Color darkBackground = Color(0xFF0B1120);
  static const Color darkSurface = Color(0xFF111827);
  static const Color darkBorder = Color(0xFF1F2937);

  /// Snackbar (Instagram-style dark pill) on light / dark themes.
  static const Color snackbar = Color(0xFF262626);
  static const Color snackbarDark = Color(0xFF3A3A3C);
  static const Color snackbarAction = Color(0xFFFF6B8E);

  static const Color star = Color(0xFFFBBF24);
  static const Color shimmerBase = Color(0xFFE2E8F0);
  static const Color shimmerHighlight = Color(0xFFF8FAFC);

  /// Urgency tags (low / medium / high).
  static Color urgency(String level) => switch (level) {
        'high' => danger,
        'medium' => warning,
        _ => success,
      };
}
