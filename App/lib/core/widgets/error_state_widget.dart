import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../l10n/l10n.dart';

/// Error message + Retry (network errors get the offline illustration).
class ErrorStateWidget extends StatelessWidget {
  const ErrorStateWidget({super.key, required this.message, required this.onRetry, this.isNetwork = false});

  final String message;
  final VoidCallback onRetry;
  final bool isNetwork;

  @override
  Widget build(BuildContext context) => Center(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isNetwork)
                SvgPicture.asset(AppAssets.noInternet, height: 140.h)
              else
                Icon(Icons.error_outline_rounded, size: 64.sp, color: AppColors.danger),
              SizedBox(height: 16.h),
              Text(
                isNetwork ? l10n.coreErrorNoInternetTitle : l10n.coreErrorTitle,
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 6.h),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
              ),
              SizedBox(height: 16.h),
              OutlinedButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh_rounded), label: Text(l10n.coreRetry)),
            ],
          ),
        ),
      );
}
