import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/l10n/l10n.dart';

BoxDecoration plannerCardDecoration() => BoxDecoration(
  color: AppColors.surface,
  borderRadius: BorderRadius.circular(14.r),
  border: Border.all(color: AppColors.border),
);

String urgencyLabel(String level) => switch (level) {
  'high' => l10n.plannerUrgencyHigh,
  'medium' => l10n.plannerUrgencyMedium,
  _ => l10n.plannerUrgencyLow,
};

/// "High urgency" etc. for asset chips.
String urgencyTagLabel(String level) => switch (level) {
  'high' => l10n.plannerUrgencyHighTag,
  'medium' => l10n.plannerUrgencyMediumTag,
  _ => l10n.plannerUrgencyLowTag,
};

/// Asset kind (annual_recurring / dispatch).
String assetKindLabel(bool isDispatch) =>
    isDispatch ? l10n.plannerKindDispatch : l10n.plannerKindAnnualRecurring;

/// Asset status (open / in_progress / closed).
String assetStatusLabel(String status) => switch (status) {
  'open' => l10n.plannerStatusOpen,
  'in_progress' => l10n.plannerStatusInProgress,
  'closed' => l10n.plannerStatusClosed,
  _ => status.replaceAll('_', ' '),
};

/// Quotation status (sent / accepted / declined / withdrawn).
String quotationStatusLabel(String status) => switch (status) {
  'sent' => l10n.plannerQuoteAwaiting,
  'accepted' => l10n.plannerQuoteAccepted,
  'declined' => l10n.plannerQuoteDeclined,
  'withdrawn' => l10n.plannerQuoteWithdrawn,
  _ => status,
};

class TagChip extends StatelessWidget {
  const TagChip({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 10.sp, color: color),
          SizedBox(width: 5.w),
        ],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ),
      ],
    ),
  );
}

class OffersBadge extends StatelessWidget {
  const OffersBadge({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
    decoration: BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: Text(
      l10n.plannerOffersCount(count),
      style: TextStyle(
        fontSize: 11.sp,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
  );
}
