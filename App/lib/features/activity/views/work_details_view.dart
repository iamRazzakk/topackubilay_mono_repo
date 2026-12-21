import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/state_view.dart';
import '../../../data/models/job_model.dart';
import '../controllers/work_details_controller.dart';
import 'widgets/job_widgets.dart';
import 'widgets/review_dialog.dart';

/// Customer job details: amounts, escrow tracker and actions.
class WorkDetailsView extends GetView<WorkDetailsController> {
  const WorkDetailsView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(title: const Text('Work details')),
    body: StateView(
      state: controller.state,
      onRetry: controller.load,
      skeleton: const _DetailsSkeleton(),
      builder: (_) => Obx(() {
        final job = controller.job.value!;
        return RefreshIndicator(
          onRefresh: () => controller.load(refresh: true),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16.w),
            children: [
              _Header(job: job),
              SizedBox(height: 12.h),
              SectionCard(
                title: 'Amount',
                child: Column(
                  children: [
                    InfoRow(
                      label: 'Subtotal',
                      value: Formatters.euro(job.amounts.subtotal),
                    ),
                    InfoRow(
                      label: 'VAT',
                      value: Formatters.euro(job.amounts.vat),
                    ),
                    const Divider(color: AppColors.divider),
                    InfoRow(
                      label: 'Total',
                      value: Formatters.euro(job.amounts.total),
                      bold: true,
                    ),
                  ],
                ),
              ),
              if (job.tracker.isNotEmpty) ...[
                SizedBox(height: 12.h),
                SectionCard(
                  title: 'Escrow tracker',
                  child: VerticalTracker(steps: job.tracker),
                ),
              ],
              SizedBox(height: 16.h),
              ..._actions(context, job),
            ],
          ),
        );
      }),
    ),
  );

  List<Widget> _actions(BuildContext context, JobModel job) {
    final gap = SizedBox(height: 10.h);
    return [
      if (job.isAwaitingPayment) ...[
        Obx(
          () => AppButton(
            label: 'Pay ${Formatters.euro(job.amounts.total)}',
            icon: Icons.lock_outline_rounded,
            isLoading: controller.isPaying.value,
            onPressed: controller.pay,
          ),
        ),
        gap,
        Obx(
          () => AppButton(
            label: 'Cancel job',
            variant: AppButtonVariant.outline,
            isLoading: controller.isCancelling.value,
            onPressed: controller.cancel,
          ),
        ),
        gap,
      ],
      if (job.isEvidenceSubmitted) ...[
        AppButton(
          label: 'Review evidence',
          icon: Icons.fact_check_outlined,
          onPressed: controller.reviewEvidence,
        ),
        gap,
      ],
      if (job.canReview) ...[
        AppButton(
          label: 'Leave a review',
          icon: Icons.star_outline_rounded,
          variant: AppButtonVariant.outline,
          onPressed: () =>
              Get.dialog(ReviewDialog(onSubmit: controller.submitReview)),
        ),
        gap,
      ],
      if (job.invoiceAvailable) ...[
        Obx(
          () => AppButton(
            label: 'Download invoice',
            icon: Icons.receipt_long_outlined,
            variant: AppButtonVariant.outline,
            isLoading: controller.isLoadingInvoice.value,
            onPressed: controller.openInvoice,
          ),
        ),
        gap,
      ],
      if (job.conversationId != null)
        AppButton(
          label: 'Open chat',
          icon: Icons.chat_bubble_outline_rounded,
          variant: AppButtonVariant.text,
          onPressed: controller.openChat,
        ),
    ];
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.job});

  final JobModel job;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.all(16.w),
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
        SizedBox(height: 8.h),
        Text(
          job.title,
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
        ),
        if (job.description != null && job.description!.isNotEmpty) ...[
          SizedBox(height: 6.h),
          Text(
            job.description!,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
        SizedBox(height: 14.h),
        Row(
          children: [
            AppAvatar(
              url: job.contractor?.avatar,
              name: job.contractor?.name ?? '',
              size: 40.r,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    job.contractor?.name ?? 'Provider',
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (job.contractor?.profession != null)
                    Text(
                      job.contractor!.profession!,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        if (job.category != null)
          InfoRow(label: 'Category', value: job.category!),
        if (job.address != null && job.address!.isNotEmpty)
          InfoRow(label: 'Address', value: job.address!),
        if (job.scheduledFor != null)
          InfoRow(
            label: 'Scheduled',
            value: Formatters.dateTime(job.scheduledFor),
          ),
        InfoRow(label: 'Created', value: Formatters.date(job.createdAt)),
        if (job.completedAt != null)
          InfoRow(label: 'Completed', value: Formatters.date(job.completedAt)),
      ],
    ),
  );
}

class _DetailsSkeleton extends StatelessWidget {
  const _DetailsSkeleton();

  @override
  Widget build(BuildContext context) => AppShimmer(
    child: ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16.w),
      children: [
        SkeletonBox(height: 200.h, radius: 14),
        SizedBox(height: 12.h),
        SkeletonBox(height: 120.h, radius: 14),
        SizedBox(height: 12.h),
        SkeletonBox(height: 240.h, radius: 14),
        SizedBox(height: 16.h),
        SkeletonBox(height: 50.h, radius: 12),
      ],
    ),
  );
}
