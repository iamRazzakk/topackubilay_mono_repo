import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/state_view.dart';
import '../../../data/models/job_model.dart';
import '../controllers/task_evidence_controller.dart';
import 'widgets/job_widgets.dart';

/// Evidence photos + summary from the provider; validate, revise or dispute.
class TaskEvidenceView extends GetView<TaskEvidenceController> {
  const TaskEvidenceView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(title: Text(l10n.activityTaskEvidenceTitle)),
    body: StateView(
      state: controller.state,
      onRetry: controller.load,
      skeleton: const _EvidenceSkeleton(),
      builder: (_) => Obx(() {
        final job = controller.job.value!;
        final evidence = job.latestEvidence;
        return RefreshIndicator(
          onRefresh: () => controller.load(refresh: true),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16.w),
            children: [
              Text(
                job.title,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 4.h),
              Text(
                '${job.code} · ${job.contractor?.name ?? l10n.activityProvider}',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 16.h),
              if (evidence == null)
                SectionCard(
                  title: l10n.activityEvidence,
                  child: Text(l10n.activityNoEvidence),
                )
              else ...[
                if (evidence.photos.isNotEmpty)
                  _Photos(photos: evidence.photos),
                SizedBox(height: 12.h),
                SectionCard(
                  title: l10n.activityWorkSummary,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (evidence.summary?.isNotEmpty ?? false)
                            ? evidence.summary!
                            : l10n.activityNoSummary,
                        style: TextStyle(fontSize: 14.sp, height: 1.4),
                      ),
                      if (evidence.note?.isNotEmpty ?? false) ...[
                        SizedBox(height: 12.h),
                        Text(
                          l10n.activityNote,
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          evidence.note!,
                          style: TextStyle(fontSize: 13.sp, height: 1.4),
                        ),
                      ],
                      SizedBox(height: 10.h),
                      Text(
                        l10n.activitySubmittedAt(
                          Formatters.dateTime(evidence.submittedAt),
                        ),
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              if (job.revisions.isNotEmpty) ...[
                SizedBox(height: 12.h),
                SectionCard(
                  title: l10n.activityRevisionHistory,
                  child: _Revisions(revisions: job.revisions),
                ),
              ],
              if (job.isEvidenceSubmitted) ...[
                SizedBox(height: 20.h),
                Obx(
                  () => AppButton(
                    label: l10n.activityValidateButton,
                    icon: Icons.verified_outlined,
                    isLoading: controller.isValidating.value,
                    onPressed: controller.validateWork,
                  ),
                ),
                SizedBox(height: 10.h),
                Obx(
                  () => AppButton(
                    label: l10n.activityRequestRevision,
                    variant: AppButtonVariant.outline,
                    isLoading: controller.isRevising.value,
                    onPressed: controller.requestRevision,
                  ),
                ),
                SizedBox(height: 10.h),
                Obx(
                  () => AppButton(
                    label: l10n.activityOpenDispute,
                    variant: AppButtonVariant.text,
                    isLoading: controller.isDisputing.value,
                    onPressed: controller.openDispute,
                  ),
                ),
              ],
            ],
          ),
        );
      }),
    ),
  );
}

class _Photos extends StatelessWidget {
  const _Photos({required this.photos});

  final List<String> photos;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 200.h,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: photos.length,
      separatorBuilder: (_, _) => SizedBox(width: 10.w),
      itemBuilder: (_, index) => GestureDetector(
        onTap: () => openPhotoViewer(photos, index),
        child: AppNetworkImage(
          url: photos[index],
          width: photos.length == 1 ? 343.w : 260.w,
          height: 200.h,
          radius: 14.r,
        ),
      ),
    ),
  );
}

class _Revisions extends StatelessWidget {
  const _Revisions({required this.revisions});

  final List<JobRevision> revisions;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (var i = 0; i < revisions.length; i++)
        Padding(
          padding: EdgeInsets.only(
            bottom: i == revisions.length - 1 ? 0 : 12.h,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 26.r,
                height: 26.r,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: AppColors.primarySoft,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${i + 1}',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      revisions[i].text,
                      style: TextStyle(fontSize: 13.sp, height: 1.4),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      Formatters.dateTime(revisions[i].createdAt),
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
    ],
  );
}

class _EvidenceSkeleton extends StatelessWidget {
  const _EvidenceSkeleton();

  @override
  Widget build(BuildContext context) => AppShimmer(
    child: ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16.w),
      children: [
        SkeletonBox(width: 220.w, height: 18.h),
        SizedBox(height: 6.h),
        SkeletonBox(width: 160.w, height: 12.h),
        SizedBox(height: 16.h),
        SkeletonBox(height: 200.h, radius: 14),
        SizedBox(height: 12.h),
        SkeletonBox(height: 140.h, radius: 14),
        SizedBox(height: 20.h),
        SkeletonBox(height: 50.h, radius: 12),
        SizedBox(height: 10.h),
        SkeletonBox(height: 50.h, radius: 12),
      ],
    ),
  );
}
