import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../data/models/job_model.dart';
import '../controllers/activity_controller.dart';
import 'widgets/job_widgets.dart';

/// Customer bottom tab: jobs with escrow tracker.
class ActivityView extends GetView<ActivityController> {
  const ActivityView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      title: Text(l10n.activityTitle),
      centerTitle: false,
      automaticallyImplyLeading: false,
    ),
    body: Column(
      children: [
        SizedBox(
          height: 48.h,
          child: Obx(() {
            // Read the Rx here: itemBuilder runs lazily, outside Obx's tracking.
            final current = controller.filterIndex.value;
            return ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
              itemCount: ActivityController.filters.length,
              separatorBuilder: (_, _) => SizedBox(width: 8.w),
              itemBuilder: (_, index) {
                final selected = current == index;
                return ChoiceChip(
                  label: Text(ActivityController.filters[index].label),
                  selected: selected,
                  showCheckmark: false,
                  onSelected: (_) => controller.selectFilter(index),
                  selectedColor: AppColors.primary,
                  backgroundColor: AppColors.surface,
                  side: BorderSide(
                    color: selected ? AppColors.primary : AppColors.border,
                  ),
                  labelStyle: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: selected ? Colors.white : AppColors.textSecondary,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                );
              },
            );
          }),
        ),
        Expanded(
          child: PagedListView<JobModel>(
            list: controller.jobs,
            skeleton: const _ActivitySkeleton(),
            empty: EmptyState(
              title: l10n.activityEmptyTitle,
              message: l10n.activityEmptyMessage,
            ),
            itemBuilder: (_, job, _) => _JobCard(job: job),
          ),
        ),
      ],
    ),
  );
}

class _JobCard extends GetView<ActivityController> {
  const _JobCard({required this.job});

  final JobModel job;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: BorderRadius.circular(14.r),
      onTap: () => controller.openJob(job),
      child: Ink(
        padding: EdgeInsets.all(14.w),
        decoration: activityCardDecoration(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    job.code,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textMuted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                JobStatusChip(status: job.status),
              ],
            ),
            SizedBox(height: 6.h),
            Text(
              job.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                AppAvatar(
                  url: job.contractor?.avatar,
                  name: job.contractor?.name ?? '',
                  size: 32.r,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    job.contractor?.name ?? l10n.activityProvider,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                Text(
                  Formatters.euro(
                    job.amounts.total > 0 ? job.amounts.total : job.amount,
                  ),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            if (job.tracker.isNotEmpty) ...[
              SizedBox(height: 14.h),
              CompactTracker(steps: job.tracker),
            ],
            if (job.isAwaitingPayment) ...[
              SizedBox(height: 14.h),
              Obx(
                () => AppButton(
                  label: l10n.activityPayNow,
                  icon: Icons.lock_outline_rounded,
                  height: 44.h,
                  isLoading: controller.payingJobId.value == job.id,
                  onPressed: () => controller.payNow(job),
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}

class _ActivitySkeleton extends StatelessWidget {
  const _ActivitySkeleton();

  @override
  Widget build(BuildContext context) => AppShimmer(
    child: ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16.w),
      itemCount: 4,
      separatorBuilder: (_, _) => SizedBox(height: 12.h),
      itemBuilder: (_, _) => Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SkeletonBox(width: 80.w, height: 12.h),
                const Spacer(),
                SkeletonBox(width: 70.w, height: 20.h, radius: 20),
              ],
            ),
            SizedBox(height: 10.h),
            SkeletonBox(width: 220.w, height: 16.h),
            SizedBox(height: 12.h),
            Row(
              children: [
                SkeletonBox(height: 32.r, circle: true),
                SizedBox(width: 8.w),
                SkeletonBox(width: 100.w, height: 12.h),
                const Spacer(),
                SkeletonBox(width: 60.w, height: 16.h),
              ],
            ),
            SizedBox(height: 16.h),
            SkeletonBox(width: double.infinity, height: 12.h),
            SizedBox(height: 6.h),
            SkeletonBox(width: 140.w, height: 10.h),
          ],
        ),
      ),
    ),
  );
}
