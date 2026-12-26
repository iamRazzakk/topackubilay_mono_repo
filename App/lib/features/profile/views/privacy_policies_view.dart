import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/state_view.dart';
import '../controllers/privacy_controller.dart';
import 'widgets/profile_widgets.dart';

class PrivacyPoliciesView extends GetView<PrivacyController> {
  const PrivacyPoliciesView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(l10n.profileMenuPrivacy)),
    body: RefreshIndicator(
      onRefresh: () => controller.load(refresh: true),
      child: StateView(
        state: controller.state,
        onRetry: controller.load,
        empty: EmptyState(title: l10n.profileNoPolicy),
        skeleton: AppShimmer(
          child: ListView(
            padding: EdgeInsets.all(16.w),
            children: [
              SkeletonBox(width: 180.w, height: 20.h),
              SizedBox(height: 16.h),
              for (var i = 0; i < 14; i++) ...[
                SkeletonBox(
                  width: i % 4 == 3 ? 200.w : double.infinity,
                  height: 12.h,
                ),
                SizedBox(height: 10.h),
              ],
            ],
          ),
        ),
        builder: (_) => ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.w),
          children: [
            ProfileCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.profilePrivacyPolicy,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (controller.updatedAt.value != null) ...[
                    SizedBox(height: 4.h),
                    Text(
                      l10n.profileLastUpdated(
                        Formatters.date(controller.updatedAt.value),
                      ),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                  SizedBox(height: 14.h),
                  SelectableText(
                    controller.text.value,
                    style: TextStyle(
                      fontSize: 14.sp,
                      height: 1.55,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
