import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../data/models/job_model.dart';

/// White card with the app's light border.
BoxDecoration activityCardDecoration() => BoxDecoration(
  color: AppColors.surface,
  borderRadius: BorderRadius.circular(14.r),
  border: Border.all(color: AppColors.border),
);

Color jobStatusColor(String status) => switch (status) {
  JobStatus.awaitingPayment => AppColors.warning,
  JobStatus.escrowFunded || JobStatus.assigned => AppColors.info,
  JobStatus.inProgress => AppColors.primary,
  JobStatus.evidenceSubmitted => const Color(0xFF8B5CF6),
  JobStatus.completed || JobStatus.paidOut => AppColors.success,
  JobStatus.disputed || JobStatus.cancelled => AppColors.danger,
  _ => AppColors.textSecondary,
};

/// Translated label for a job status (unknown values are shown as is).
String jobStatusLabel(String status) => switch (status) {
  JobStatus.awaitingPayment => l10n.activityStatusAwaitingPayment,
  JobStatus.escrowFunded => l10n.activityStatusEscrowFunded,
  JobStatus.assigned => l10n.activityStatusAssigned,
  JobStatus.inProgress => l10n.activityStatusInProgress,
  JobStatus.evidenceSubmitted => l10n.activityStatusEvidenceSubmitted,
  JobStatus.completed => l10n.activityStatusCompleted,
  JobStatus.paidOut => l10n.activityStatusPaidOut,
  JobStatus.disputed => l10n.activityStatusDisputed,
  JobStatus.refunded => l10n.activityStatusRefunded,
  JobStatus.cancelled => l10n.activityStatusCancelled,
  _ => status,
};

class JobStatusChip extends StatelessWidget {
  const JobStatusChip({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final color = jobStatusColor(status);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        jobStatusLabel(status),
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

/// Horizontal dots + bars for the job card.
class CompactTracker extends StatelessWidget {
  const CompactTracker({super.key, required this.steps});

  final List<TrackerStep> steps;

  @override
  Widget build(BuildContext context) {
    if (steps.isEmpty) return const SizedBox.shrink();
    final current = steps.lastIndexWhere((step) => step.isCompleted);
    final label = current == -1 ? steps.first.title : steps[current].title;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            for (var i = 0; i < steps.length; i++) ...[
              Container(
                width: 12.r,
                height: 12.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: steps[i].isCompleted
                      ? AppColors.primary
                      : AppColors.surface,
                  border: Border.all(
                    color: steps[i].isCompleted
                        ? AppColors.primary
                        : AppColors.border,
                    width: 2,
                  ),
                ),
              ),
              if (i < steps.length - 1)
                Expanded(
                  child: Container(
                    height: 2.h,
                    color: steps[i + 1].isCompleted
                        ? AppColors.primary
                        : AppColors.border,
                  ),
                ),
            ],
          ],
        ),
        SizedBox(height: 6.h),
        Text(
          l10n.activityStepOf(
            current < 0 ? 1 : current + 1,
            steps.length,
            label,
          ),
          style: TextStyle(fontSize: 11.sp, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

/// Vertical milestone list for job details.
class VerticalTracker extends StatelessWidget {
  const VerticalTracker({super.key, required this.steps});

  final List<TrackerStep> steps;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (var i = 0; i < steps.length; i++)
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 22.r,
                    height: 22.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: steps[i].isCompleted
                          ? AppColors.primary
                          : AppColors.surface,
                      border: Border.all(
                        color: steps[i].isCompleted
                            ? AppColors.primary
                            : AppColors.border,
                        width: 2,
                      ),
                    ),
                    child: steps[i].isCompleted
                        ? Icon(Icons.check, size: 13.sp, color: Colors.white)
                        : null,
                  ),
                  if (i < steps.length - 1)
                    Expanded(
                      child: Container(
                        width: 2.w,
                        color: steps[i + 1].isCompleted
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                    ),
                ],
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 18.h, top: 1.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        steps[i].title,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: steps[i].isCompleted
                              ? AppColors.textPrimary
                              : AppColors.textMuted,
                        ),
                      ),
                      if (steps[i].subtitle != null) ...[
                        SizedBox(height: 2.h),
                        Text(
                          steps[i].subtitle!,
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                      if (steps[i].at != null) ...[
                        SizedBox(height: 2.h),
                        Text(
                          Formatters.dateTime(steps[i].at),
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
    ],
  );
}

/// Section card with a title.
class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(16.w),
    decoration: activityCardDecoration(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 12.h),
        child,
      ],
    ),
  );
}

class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(vertical: 4.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
          ),
        ),
        SizedBox(width: 12.w),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: bold ? 15.sp : 13.sp,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              color: bold ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
        ),
      ],
    ),
  );
}

/// Full-screen swipeable photo viewer.
void openPhotoViewer(List<String> urls, int initialIndex) {
  Get.dialog(
    Dialog.fullscreen(
      backgroundColor: Colors.black,
      child: Stack(
        children: [
          PageView.builder(
            controller: PageController(initialPage: initialIndex),
            itemCount: urls.length,
            itemBuilder: (_, index) => InteractiveViewer(
              child: Center(
                child: AppNetworkImage(url: urls[index], fit: BoxFit.contain),
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: AlignmentDirectional.topEnd,
              child: IconButton(
                onPressed: Get.back,
                icon: const Icon(Icons.close_rounded, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
