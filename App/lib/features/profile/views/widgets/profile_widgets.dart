import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/l10n/l10n.dart';

/// White card with a light border (14r radius).
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.borderColor,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? color;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: padding ?? EdgeInsets.all(16.w),
    decoration: BoxDecoration(
      color: color ?? AppColors.surface,
      borderRadius: BorderRadius.circular(14.r),
      border: Border.all(color: borderColor ?? AppColors.border),
    ),
    // ListTiles inside paint their ink on the nearest Material; without this
    // the coloured box hides it (and Flutter reports an error in debug).
    child: Material(type: MaterialType.transparency, child: child),
  );
}

/// Five stars for a 0-5 rating (half stars supported).
class StarRow extends StatelessWidget {
  const StarRow({super.key, required this.rating, this.size = 16});

  final num rating;
  final double size;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (var i = 1; i <= 5; i++)
        Icon(
          rating >= i
              ? Icons.star_rounded
              : rating >= i - 0.5
              ? Icons.star_half_rounded
              : Icons.star_outline_rounded,
          size: size.sp,
          color: AppColors.star,
        ),
    ],
  );
}

/// Small coloured pill.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20.r),
    ),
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
  );

  /// Colour for common API statuses.
  static Color colorFor(String status) => switch (status) {
    'paid' ||
    'completed' ||
    'succeeded' ||
    'review_removed' ||
    'active' => AppColors.success,
    'failed' || 'dismissed' || 'canceled' || 'cancelled' => AppColors.danger,
    'open' || 'pending' || 'processing' || 'in_transit' => AppColors.warning,
    _ => AppColors.info,
  };
}

/// Title + optional subtitle row used in headers.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(bottom: 10.h),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 15.sp,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    ),
  );
}

String humanize(String value) {
  if (value.isEmpty) return value;
  final text = value.replaceAll('_', ' ');
  return text[0].toUpperCase() + text.substring(1);
}

/// Translated label for an API status (subscriptions, payouts); unknown values are humanized.
String statusLabel(String status) => switch (status) {
  'active' => l10n.profileStatusActive,
  'trialing' => l10n.profileStatusTrialing,
  'past_due' => l10n.profileStatusPastDue,
  'canceled' || 'cancelled' => l10n.profileStatusCanceled,
  'incomplete' => l10n.profileStatusIncomplete,
  'unpaid' => l10n.profileStatusUnpaid,
  'paid' => l10n.profileStatusPaid,
  'pending' => l10n.profilePending,
  'in_transit' => l10n.profileStatusInTransit,
  'failed' => l10n.profileStatusFailed,
  'processing' => l10n.profileStatusProcessing,
  'completed' => l10n.profileStatusCompleted,
  'succeeded' => l10n.profileStatusSucceeded,
  _ => humanize(status),
};

/// Translated label for a payout method (`standard`, `instant`).
String payoutMethodLabel(String method) => switch (method) {
  'standard' => l10n.profileMethodStandard,
  'instant' => l10n.profileMethodInstant,
  _ => humanize(method),
};

/// Translated label for a review appeal status.
String appealStatusLabel(String status) => switch (status) {
  'open' => l10n.profileAppealStatusOpen,
  'review_removed' => l10n.profileAppealStatusRemoved,
  'dismissed' => l10n.profileAppealStatusDismissed,
  _ => humanize(status),
};

/// API values of the appeal reasons, in display order.
const appealReasonKeys = [
  'false_review',
  'abuse',
  'off_topic',
  'misleading',
  'policy_violation',
  'spam',
  'mistake',
  'other',
];

/// Translated label for an appeal reason (category).
String appealReasonLabel(String category) => switch (category) {
  'false_review' => l10n.profileReasonFalseReview,
  'abuse' => l10n.profileReasonAbuse,
  'off_topic' => l10n.profileReasonOffTopic,
  'misleading' => l10n.profileReasonMisleading,
  'policy_violation' => l10n.profileReasonPolicyViolation,
  'spam' => l10n.profileReasonSpam,
  'mistake' => l10n.profileReasonMistake,
  'other' => l10n.profileReasonOther,
  _ => humanize(category),
};
