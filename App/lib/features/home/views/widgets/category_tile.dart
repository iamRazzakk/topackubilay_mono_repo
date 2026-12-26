import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../data/models/service_category_model.dart';

/// Service category card: icon, name, "Rates from €65/hr".
class CategoryTile extends StatelessWidget {
  const CategoryTile({super.key, required this.category, required this.onTap});

  final ServiceCategoryModel category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Ink(
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CategoryIcon(category: category),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (category.startingRate != null) ...[
                  SizedBox(height: 2.h),
                  Text(
                    l10n.homeRatesFrom(Formatters.hourly(category.startingRate)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

/// Category icon: remote image when the API gives a URL, else a trade icon.
class CategoryIcon extends StatelessWidget {
  const CategoryIcon({super.key, required this.category, this.size = 40});

  final ServiceCategoryModel category;
  final double size;

  IconData get _fallback {
    final name = '${category.icon ?? ''} ${category.name}'.toLowerCase();
    if (name.contains('plumb') ||
        name.contains('water') ||
        name.contains('pipe')) {
      return Icons.plumbing_rounded;
    }
    if (name.contains('electric')) return Icons.electrical_services_rounded;
    if (name.contains('boiler') || name.contains('heat')) {
      return Icons.local_fire_department_rounded;
    }
    if (name.contains('roof') || name.contains('mason')) {
      return Icons.roofing_rounded;
    }
    if (name.contains('paint')) return Icons.format_paint_rounded;
    if (name.contains('clean')) return Icons.cleaning_services_rounded;
    if (name.contains('garden')) return Icons.yard_rounded;
    if (name.contains('air') || name.contains('hvac') || name.contains('cool')) {
      return Icons.ac_unit_rounded;
    }
    if (name.contains('carpent') || name.contains('wood')) {
      return Icons.carpenter_rounded;
    }
    if (name.contains('lock')) return Icons.lock_rounded;
    return Icons.handyman_rounded;
  }

  @override
  Widget build(BuildContext context) {
    final icon = category.icon ?? '';
    final isUrl = icon.startsWith('http');
    return Container(
      width: size.r,
      height: size.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: isUrl
          ? AppNetworkImage(
              url: icon,
              width: size.r * 0.6,
              height: size.r * 0.6,
              fit: BoxFit.contain,
            )
          : Icon(_fallback, color: AppColors.primary, size: size.r * 0.55),
    );
  }
}
