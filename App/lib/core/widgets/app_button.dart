import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_colors.dart';

enum AppButtonVariant { primary, outline, text, danger }

/// Full-width action button with a built-in spinner.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.height,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;
  final IconData? icon;
  final double? height;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final color = variant == AppButtonVariant.danger ? AppColors.danger : AppColors.primary;
    final filled = variant == AppButtonVariant.primary || variant == AppButtonVariant.danger;
    final foreground = filled ? Colors.white : color;
    final action = isLoading ? null : onPressed;

    final child = isLoading
        ? SizedBox(
            width: 20.r,
            height: 20.r,
            child: CircularProgressIndicator(strokeWidth: 2.2, color: foreground),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 18.sp, color: foreground), SizedBox(width: 8.w)],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600, color: foreground),
                ),
              ),
            ],
          );

    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r));
    final size = Size(expand ? double.infinity : 0, height ?? 50.h);

    final Widget button = switch (variant) {
      AppButtonVariant.outline => OutlinedButton(
          onPressed: action,
          style: OutlinedButton.styleFrom(
            minimumSize: size,
            shape: shape,
            side: BorderSide(color: color.withValues(alpha: action == null && !isLoading ? 0.4 : 1)),
          ),
          child: child,
        ),
      AppButtonVariant.text => TextButton(
          onPressed: action,
          style: TextButton.styleFrom(minimumSize: size, shape: shape),
          child: child,
        ),
      _ => ElevatedButton(
          onPressed: action,
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            disabledBackgroundColor: color.withValues(alpha: isLoading ? 0.85 : 0.4),
            foregroundColor: Colors.white,
            minimumSize: size,
            elevation: 0,
            shape: shape,
          ),
          child: child,
        ),
    };
    return button;
  }
}
