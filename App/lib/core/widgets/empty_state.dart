import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../l10n/l10n.dart';

/// Illustration + title + optional action, for empty lists.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    this.title,
    this.message,
    this.image = AppAssets.noData,
    this.actionLabel,
    this.onAction,
  });

  /// Defaults to "Nothing here yet" (translated).
  final String? title;
  final String? message;
  final String image;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Center(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(image, height: 150.h),
              SizedBox(height: 20.h),
              Text(title ?? l10n.coreEmptyTitle, textAlign: TextAlign.center, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
              if (message != null) ...[
                SizedBox(height: 6.h),
                Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
                ),
              ],
              if (actionLabel != null && onAction != null) ...[
                SizedBox(height: 16.h),
                OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
              ],
            ],
          ),
        ),
      );
}
