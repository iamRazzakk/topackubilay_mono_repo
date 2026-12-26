import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../data/models/job_model.dart';

/// Job card used in the planner lists.
class AgendaJobCard extends StatelessWidget {
  const AgendaJobCard({
    super.key,
    required this.job,
    required this.onMap,
    required this.onStart,
    required this.onSubmitEvidence,
    required this.onChat,
    this.isStarting = false,
  });

  final JobModel job;
  final bool isStarting;
  final VoidCallback onMap;
  final VoidCallback onStart;
  final VoidCallback onSubmitEvidence;
  final VoidCallback onChat;

  @override
  Widget build(BuildContext context) {
    final amount = job.amounts.providerAmount ?? job.amount;
    final hasAddress = (job.address ?? '').trim().isNotEmpty;
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  job.code,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Flexible(child: JobStatusChip(status: job.status)),
            ],
          ),
          SizedBox(height: 6.h),
          Text(
            job.title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          if (job.customer != null) ...[
            SizedBox(height: 8.h),
            _InfoRow(
              icon: Icons.person_outline_rounded,
              text: job.customer!.name,
            ),
          ],
          if (hasAddress) ...[
            SizedBox(height: 6.h),
            Row(
              children: [
                Expanded(
                  child: _InfoRow(
                    icon: Icons.location_on_outlined,
                    text: job.address!,
                  ),
                ),
                TextButton.icon(
                  onPressed: onMap,
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                  ),
                  icon: Icon(Icons.map_outlined, size: 16.sp),
                  label: Text(
                    l10n.agendaMap,
                    style: TextStyle(fontSize: 13.sp),
                  ),
                ),
              ],
            ),
          ],
          if (job.scheduledFor != null) ...[
            SizedBox(height: 6.h),
            _InfoRow(
              icon: Icons.event_outlined,
              text: Formatters.dateTime(job.scheduledFor),
            ),
          ],
          SizedBox(height: 10.h),
          const Divider(height: 1, color: AppColors.divider),
          SizedBox(height: 10.h),
          Row(
            children: [
              // Big amounts shrink to fit rather than hide digits.
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    Formatters.euro(amount),
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              if (job.conversationId != null)
                IconButton(
                  tooltip: l10n.agendaChat,
                  onPressed: onChat,
                  style: IconButton.styleFrom(
                    backgroundColor: AppColors.primarySoft,
                  ),
                  icon: Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 20.sp,
                    color: AppColors.primary,
                  ),
                ),
            ],
          ),
          if (job.canStart) ...[
            SizedBox(height: 10.h),
            AppButton(
              label: l10n.agendaStartJob,
              icon: Icons.play_arrow_rounded,
              height: 44.h,
              isLoading: isStarting,
              onPressed: onStart,
            ),
          ] else if (job.isInProgress) ...[
            SizedBox(height: 10.h),
            AppButton(
              label: l10n.agendaSubmitEvidence,
              icon: Icons.task_alt_rounded,
              height: 44.h,
              onPressed: onSubmitEvidence,
            ),
          ],
        ],
      ),
    );
  }
}

/// Coloured status pill for a job.
class JobStatusChip extends StatelessWidget {
  const JobStatusChip({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      JobStatus.escrowFunded || JobStatus.assigned => AppColors.info,
      JobStatus.inProgress => AppColors.warning,
      JobStatus.evidenceSubmitted => AppColors.primary,
      JobStatus.completed || JobStatus.paidOut => AppColors.success,
      JobStatus.disputed ||
      JobStatus.cancelled ||
      JobStatus.refunded => AppColors.danger,
      _ => AppColors.textSecondary,
    };
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        JobStatus.label(status),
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
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, size: 16.sp, color: AppColors.textSecondary),
      SizedBox(width: 6.w),
      Expanded(
        child: Text(
          text,
          style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
        ),
      ),
    ],
  );
}
