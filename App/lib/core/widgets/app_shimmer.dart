import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../constants/app_colors.dart';

/// Shimmer wrapper for skeleton layouts.
class AppShimmer extends StatelessWidget {
  const AppShimmer({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: dark ? AppColors.darkBorder : AppColors.shimmerBase,
      highlightColor: dark ? AppColors.darkSurface : AppColors.shimmerHighlight,
      child: child,
    );
  }
}

/// One grey block inside an [AppShimmer].
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({super.key, this.width, required this.height, this.radius = 8, this.circle = false});

  final double? width;
  final double height;
  final double radius;
  final bool circle;

  @override
  Widget build(BuildContext context) => Container(
        width: circle ? height : width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: circle ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: circle ? null : BorderRadius.circular(radius.r),
        ),
      );
}

/// Generic list skeleton: [count] cards with avatar + two lines.
class ListSkeleton extends StatelessWidget {
  const ListSkeleton({super.key, this.count = 6, this.itemHeight = 84, this.padding, this.showAvatar = true});

  final int count;
  final double itemHeight;
  final EdgeInsetsGeometry? padding;
  final bool showAvatar;

  @override
  Widget build(BuildContext context) => AppShimmer(
        child: ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          padding: padding ?? EdgeInsets.all(16.w),
          itemCount: count,
          separatorBuilder: (_, _) => SizedBox(height: 12.h),
          itemBuilder: (_, _) => Container(
            height: itemHeight.h,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Row(
              children: [
                if (showAvatar) ...[SkeletonBox(height: 48.r, circle: true), SizedBox(width: 12.w)],
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SkeletonBox(width: 160.w, height: 14.h),
                      SizedBox(height: 8.h),
                      SkeletonBox(width: double.infinity, height: 12.h),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
