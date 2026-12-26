import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../data/models/asset_model.dart';

class OpportunityCard extends StatelessWidget {
  const OpportunityCard({
    super.key,
    required this.opportunity,
    required this.onTap,
  });

  final OpportunityModel opportunity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final o = opportunity;
    final urgency = AppColors.urgency(o.urgency);
    final distance = Formatters.distance(o.distanceKm);
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: AppColors.border),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 5.w,
                  decoration: BoxDecoration(
                    color: urgency,
                    borderRadius: BorderRadiusDirectional.horizontal(
                      start: Radius.circular(14.r),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(12.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppNetworkImage(
                              url: o.images.isEmpty ? null : o.images.first,
                              width: 72.r,
                              height: 72.r,
                              radius: 10.r,
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Wrap: long translated tags go to a
                                  // second line instead of overflowing.
                                  Wrap(
                                    spacing: 6.w,
                                    runSpacing: 4.h,
                                    children: [
                                      _Tag(
                                        label: o.isDispatch
                                            ? l10n.opportunitiesDispatch
                                            : l10n.opportunitiesAnnualRecurring,
                                        color: AppColors.primary,
                                      ),
                                      _Tag(
                                        label: _urgencyLabel(o.urgency),
                                        color: urgency,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 6.h),
                                  Text(
                                    o.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  if (o.category != null) ...[
                                    SizedBox(height: 2.h),
                                    Text(
                                      o.category!,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColors.textSecondary,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Wrap(
                          spacing: 14.w,
                          runSpacing: 4.h,
                          children: [
                            if (distance.isNotEmpty)
                              _Info(
                                icon: Icons.near_me_outlined,
                                text: distance,
                              ),
                            if (o.targetInspectionDate != null)
                              _Info(
                                icon: Icons.event_outlined,
                                text: Formatters.date(o.targetInspectionDate),
                              ),
                          ],
                        ),
                        Divider(height: 20.h, color: AppColors.divider),
                        Row(
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                AppAvatar(
                                  url: o.customer.avatar,
                                  name: o.customer.name,
                                  size: 28.r,
                                ),
                                if (o.customer.isOnline)
                                  PositionedDirectional(
                                    end: -1,
                                    bottom: -1,
                                    child: Container(
                                      width: 10.r,
                                      height: 10.r,
                                      decoration: BoxDecoration(
                                        color: AppColors.success,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Text(
                                o.customer.name,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: AppColors.textMuted,
                              size: 20.sp,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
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
}

class _Info extends StatelessWidget {
  const _Info({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 15.sp, color: AppColors.textSecondary),
      SizedBox(width: 4.w),
      Flexible(
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
        ),
      ),
    ],
  );
}

/// Translated urgency level; unknown values are shown capitalised.
String _urgencyLabel(String value) => switch (value) {
  'low' => l10n.opportunitiesUrgencyLow,
  'medium' => l10n.opportunitiesUrgencyMedium,
  'high' => l10n.opportunitiesUrgencyHigh,
  '' => value,
  _ => '${value[0].toUpperCase()}${value.substring(1)}',
};
