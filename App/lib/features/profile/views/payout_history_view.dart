import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/view_state.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state_widget.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../data/models/earnings_models.dart';
import '../controllers/earnings_controller.dart';
import 'widgets/profile_widgets.dart';

class PayoutHistoryView extends GetView<EarningsController> {
  const PayoutHistoryView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(l10n.profileMenuPayoutHistory)),
    body: Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.w, 16.w, 0),
          child: _SummarySection(controller: controller),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 0),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: SectionTitle(l10n.profilePayouts),
          ),
        ),
        Expanded(
          child: PagedListView<PayoutModel>(
            list: controller.payouts,
            padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.w),
            empty: EmptyState(
              title: l10n.profilePayoutsEmptyTitle,
              message: l10n.profilePayoutsEmptyMessage,
            ),
            itemBuilder: (_, payout, _) => _PayoutTile(payout: payout),
          ),
        ),
      ],
    ),
  );
}

class _SummarySection extends StatelessWidget {
  const _SummarySection({required this.controller});

  final EarningsController controller;

  @override
  Widget build(BuildContext context) => Obx(() {
    final state = controller.summaryState;
    switch (state.status.value) {
      case ViewStatus.loading:
        return AppShimmer(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: SkeletonBox(height: 90.h, radius: 14.r),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: SkeletonBox(height: 90.h, radius: 14.r),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              SkeletonBox(height: 48.h, radius: 12.r),
            ],
          ),
        );
      case ViewStatus.error:
        return SizedBox(
          height: 200.h,
          child: ErrorStateWidget(
            message: state.errorMessage.value,
            isNetwork: state.isNetworkError.value,
            onRetry: controller.loadSummary,
          ),
        );
      case ViewStatus.success:
      case ViewStatus.empty:
        final summary = controller.summary.value;
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: l10n.profileNetEarning,
                    value: Formatters.euro(summary.netEarning),
                    caption: l10n.profilePaidJobs(summary.paidJobs),
                    color: AppColors.success,
                    icon: Icons.account_balance_wallet_outlined,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _StatCard(
                    label: l10n.profilePending,
                    value: Formatters.euro(summary.pending),
                    caption: l10n.profilePendingJobs(summary.pendingJobs),
                    color: AppColors.warning,
                    icon: Icons.schedule_rounded,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            if (!controller.payoutsEnabled) ...[
              ProfileCard(
                padding: EdgeInsets.all(12.w),
                color: AppColors.info.withValues(alpha: 0.08),
                borderColor: AppColors.info.withValues(alpha: 0.4),
                child: Text(
                  controller.connect.value.hasAccount
                      ? l10n.profilePayoutFinishSetup
                      : l10n.profilePayoutStartSetup,
                  style: TextStyle(fontSize: 13.sp, height: 1.4),
                ),
              ),
              SizedBox(height: 12.h),
              AppButton(
                label: l10n.profileSetUpPayouts,
                icon: Icons.account_balance_outlined,
                isLoading: controller.isOpeningOnboarding.value,
                onPressed: controller.setUpPayouts,
              ),
            ] else if (controller.canWithdraw)
              AppButton(
                label: l10n.profileWithdrawAmount(
                  Formatters.euro(summary.pending),
                ),
                icon: Icons.south_rounded,
                isLoading: controller.isWithdrawing.value,
                onPressed: controller.withdraw,
              ),
          ],
        );
    }
  });
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.caption,
    required this.color,
    required this.icon,
  });

  final String label;
  final String value;
  final String caption;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) => ProfileCard(
    padding: EdgeInsets.all(14.w),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18.sp, color: color),
            SizedBox(width: 6.w),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            value,
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w800),
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          caption,
          style: TextStyle(fontSize: 11.sp, color: AppColors.textMuted),
        ),
      ],
    ),
  );
}

class _PayoutTile extends StatelessWidget {
  const _PayoutTile({required this.payout});

  final PayoutModel payout;

  @override
  Widget build(BuildContext context) => ProfileCard(
    padding: EdgeInsets.all(14.w),
    child: Row(
      children: [
        Container(
          padding: EdgeInsets.all(10.r),
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(
            Icons.payments_outlined,
            size: 20.sp,
            color: AppColors.primary,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Formatters.euro(payout.amount),
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 2.h),
              Text(
                [
                  Formatters.date(payout.createdAt),
                  if ((payout.method ?? '').isNotEmpty)
                    payoutMethodLabel(payout.method!),
                ].join(' · '),
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        Flexible(
          child: StatusChip(
            label: statusLabel(payout.status),
            color: StatusChip.colorFor(payout.status),
          ),
        ),
      ],
    ),
  );
}
