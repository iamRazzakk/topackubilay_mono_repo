import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../data/models/artisan_models.dart';

/// White card with 14r radius and a light border.
BoxDecoration artisanCardDecoration() => BoxDecoration(
  color: AppColors.surface,
  borderRadius: BorderRadius.circular(14.r),
  border: Border.all(color: AppColors.border),
);

/// ★ 4.5 (12)
class RatingLabel extends StatelessWidget {
  const RatingLabel({
    super.key,
    required this.average,
    this.count,
    this.size = 13,
  });

  final double average;
  final int? count;
  final double size;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.star_rounded, color: AppColors.star, size: (size + 3).sp),
      SizedBox(width: 3.w),
      Text(
        Formatters.rating(average),
        style: TextStyle(
          fontSize: size.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      if (count != null)
        Flexible(
          child: Text(
            ' ($count)',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: size.sp, color: AppColors.textSecondary),
          ),
        ),
    ],
  );
}

/// Row of five stars for an integer/decimal rating.
class StarRow extends StatelessWidget {
  const StarRow({super.key, required this.rating, this.size = 16});

  final num rating;
  final double size;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: List.generate(5, (index) {
      final value = rating - index;
      final icon = value >= 1
          ? Icons.star_rounded
          : value >= 0.5
          ? Icons.star_half_rounded
          : Icons.star_outline_rounded;
      return Icon(icon, size: size.sp, color: AppColors.star);
    }),
  );
}

class VerifiedBadge extends StatelessWidget {
  const VerifiedBadge({super.key, this.size = 16});

  final double size;

  @override
  Widget build(BuildContext context) =>
      Icon(Icons.verified_rounded, size: size.sp, color: AppColors.info);
}

/// Directory card for a technician or company.
class ArtisanCard extends StatelessWidget {
  const ArtisanCard({
    super.key,
    required this.artisan,
    required this.onTap,
    this.onChat,
    this.isChatLoading = false,
    this.chatLabel,
  });

  final ArtisanModel artisan;
  final VoidCallback onTap;
  final VoidCallback? onChat;
  final bool isChatLoading;

  /// Defaults to "Chat" in the current language.
  final String? chatLabel;

  @override
  Widget build(BuildContext context) {
    final meta = <String>[
      if (artisan.completedJobs > 0)
        l10n.artisanJobsCount(artisan.completedJobs),
      if (artisan.distanceKm != null) Formatters.distance(artisan.distanceKm),
    ];
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: Ink(
          padding: EdgeInsets.all(12.w),
          decoration: artisanCardDecoration(),
          child: Row(
            children: [
              AppAvatar(url: artisan.avatar, name: artisan.name, size: 54.r),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            artisan.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        if (artisan.isVerified) ...[
                          SizedBox(width: 4.w),
                          const VerifiedBadge(size: 15),
                        ],
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      artisan.type == 'company'
                          ? l10n.artisanCategoryCompany(artisan.categoryLabel)
                          : artisan.categoryLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    // Wrap: on narrow screens the price moves under the rating.
                    Wrap(
                      spacing: 10.w,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        RatingLabel(
                          average: artisan.rating.average,
                          count: artisan.rating.count,
                          size: 12,
                        ),
                        if (artisan.priceFrom != null)
                          Text(
                            l10n.artisanPriceFrom(
                              Formatters.hourly(artisan.priceFrom),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                      ],
                    ),
                    if (meta.isNotEmpty) ...[
                      SizedBox(height: 4.h),
                      Text(
                        meta.join(' · '),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (onChat != null) ...[
                SizedBox(width: 8.w),
                // Long translated labels ("Angebot anfragen") wrap to a
                // second line instead of squeezing the name column.
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 112.w),
                  child: FilledButton(
                    onPressed: isChatLoading ? null : onChat,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primarySoft,
                      foregroundColor: AppColors.primary,
                      minimumSize: Size(0, 34.h),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 4.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                    ),
                    child: isChatLoading
                        ? SizedBox(
                            width: 16.r,
                            height: 16.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.primary,
                            ),
                          )
                        : Text(
                            chatLabel ?? l10n.artisanChat,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Skeleton for the artisan details header.
class ArtisanDetailsSkeleton extends StatelessWidget {
  const ArtisanDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) => AppShimmer(
    child: ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16.w),
      children: [
        Center(child: SkeletonBox(height: 88.r, circle: true)),
        SizedBox(height: 12.h),
        Center(
          child: SkeletonBox(width: 160.w, height: 16.h),
        ),
        SizedBox(height: 8.h),
        Center(
          child: SkeletonBox(width: 100.w, height: 12.h),
        ),
        SizedBox(height: 20.h),
        SkeletonBox(width: double.infinity, height: 70.h, radius: 14),
        SizedBox(height: 16.h),
        SkeletonBox(width: double.infinity, height: 60.h, radius: 14),
        SizedBox(height: 16.h),
        SkeletonBox(width: double.infinity, height: 40.h, radius: 12),
        SizedBox(height: 12.h),
        for (var i = 0; i < 3; i++) ...[
          SkeletonBox(width: double.infinity, height: 64.h, radius: 14),
          SizedBox(height: 12.h),
        ],
      ],
    ),
  );
}
