import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/state_view.dart';
import '../../../data/models/subscription_models.dart';
import '../controllers/subscription_controller.dart';
import 'widgets/profile_widgets.dart';

class SubscriptionView extends GetView<SubscriptionController> {
  const SubscriptionView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(l10n.profileMenuSubscription)),
    body: RefreshIndicator(
      onRefresh: () => controller.load(refresh: true),
      child: StateView(
        state: controller.state,
        onRetry: controller.load,
        skeleton: AppShimmer(
          child: ListView(
            padding: EdgeInsets.all(16.w),
            children: [
              SkeletonBox(height: 120.h, radius: 14.r),
              SizedBox(height: 20.h),
              SkeletonBox(width: 140.w, height: 18.h),
              SizedBox(height: 12.h),
              for (var i = 0; i < 2; i++) ...[
                SkeletonBox(height: 200.h, radius: 14.r),
                SizedBox(height: 12.h),
              ],
            ],
          ),
        ),
        builder: (_) => Obx(() {
          final mine = controller.mine.value;
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16.w),
            children: [
              if (mine != null && !mine.enabled) ...[
                ProfileCard(
                  color: AppColors.info.withValues(alpha: 0.08),
                  borderColor: AppColors.info.withValues(alpha: 0.4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        color: AppColors.info,
                        size: 22.sp,
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Text(
                          l10n.profileSubscriptionsUnavailable,
                          style: TextStyle(fontSize: 13.sp, height: 1.4),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h),
              ],
              if (mine != null)
                _CurrentPlanCard(mine: mine, controller: controller),
              if (mine == null || mine.enabled) ...[
                SizedBox(height: 20.h),
                SectionTitle(l10n.profilePlans),
                if (controller.packages.isEmpty)
                  Text(
                    l10n.profileNoPlans,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                for (final package in controller.packages) ...[
                  _PackageCard(package: package, controller: controller),
                  SizedBox(height: 12.h),
                ],
              ],
            ],
          );
        }),
      ),
    ),
  );
}

class _CurrentPlanCard extends StatelessWidget {
  const _CurrentPlanCard({required this.mine, required this.controller});

  final MySubscription mine;
  final SubscriptionController controller;

  @override
  Widget build(BuildContext context) {
    final hasPlan = mine.premium || mine.packageName != null;
    return ProfileCard(
      color: mine.premium ? AppColors.primarySoft : null,
      borderColor: mine.premium
          ? AppColors.primary.withValues(alpha: 0.3)
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                mine.premium
                    ? Icons.workspace_premium_rounded
                    : Icons.person_outline_rounded,
                color: AppColors.primary,
                size: 26.sp,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.profileCurrentPlan,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    Text(
                      mine.packageName ??
                          (mine.premium
                              ? l10n.profilePlanPremium
                              : l10n.profilePlanFree),
                      style: TextStyle(
                        fontSize: 17.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              if (mine.status != null)
                Flexible(
                  child: StatusChip(
                    label: statusLabel(mine.status!),
                    color: StatusChip.colorFor(mine.status!),
                  ),
                ),
            ],
          ),
          if (mine.currentPeriodEnd != null) ...[
            SizedBox(height: 12.h),
            Text(
              mine.cancelAtPeriodEnd
                  ? l10n.profileEndsOn(Formatters.date(mine.currentPeriodEnd))
                  : l10n.profileRenewsOn(
                      Formatters.date(mine.currentPeriodEnd),
                    ),
              style: TextStyle(
                fontSize: 13.sp,
                color: mine.cancelAtPeriodEnd
                    ? AppColors.warning
                    : AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          if (mine.maxAssets != null || mine.dailyMessages != null) ...[
            SizedBox(height: 8.h),
            Text(
              [
                if (mine.maxAssets != null)
                  l10n.profileUpToAssets(mine.maxAssets!),
                if (mine.dailyMessages != null)
                  l10n.profileMessagesPerDay(mine.dailyMessages!),
              ].join(' · '),
              style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
            ),
          ],
          if (mine.enabled &&
              hasPlan &&
              mine.premium &&
              !mine.cancelAtPeriodEnd) ...[
            SizedBox(height: 14.h),
            Obx(
              () => AppButton(
                label: l10n.profileCancelSubscription,
                variant: AppButtonVariant.outline,
                height: 44.h,
                isLoading: controller.isCancelling.value,
                onPressed: controller.cancel,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PackageCard extends StatelessWidget {
  const _PackageCard({required this.package, required this.controller});

  final SubscriptionPackage package;
  final SubscriptionController controller;

  @override
  Widget build(BuildContext context) => Obx(() {
    final isCurrent = controller.isCurrent(package);
    final busy = controller.subscribingId.value;
    return ProfileCard(
      borderColor: isCurrent ? AppColors.primary : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  package.name,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (isCurrent)
                Flexible(
                  child: StatusChip(
                    label: l10n.profileStatusCurrent,
                    color: AppColors.primary,
                  ),
                ),
            ],
          ),
          SizedBox(height: 6.h),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: package.isFree
                      ? l10n.profilePlanFree
                      : Formatters.euro(package.price, compact: true),
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
                if (!package.isFree)
                  TextSpan(
                    text:
                        ' / ${package.durationMonths == 1 ? l10n.profilePeriodMonth : l10n.profilePeriodMonths(package.durationMonths)}',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          if (package.features.isNotEmpty) ...[
            SizedBox(height: 10.h),
            for (final feature in package.features)
              Padding(
                padding: EdgeInsetsDirectional.only(bottom: 6.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: 16.sp,
                      color: AppColors.success,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        feature,
                        style: TextStyle(fontSize: 13.sp, height: 1.3),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          if (!isCurrent && !package.isFree) ...[
            SizedBox(height: 10.h),
            AppButton(
              label: l10n.profileSubscribe,
              height: 44.h,
              isLoading: busy == package.id,
              onPressed: busy == null
                  ? () => controller.subscribe(package)
                  : null,
            ),
          ],
        ],
      ),
    );
  });
}
