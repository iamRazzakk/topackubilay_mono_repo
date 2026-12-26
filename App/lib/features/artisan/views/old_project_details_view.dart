import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../data/models/artisan_models.dart';
import '../controllers/old_project_details_controller.dart';
import 'widgets/artisan_widgets.dart';

/// A completed project from an artisan's portfolio.
class OldProjectDetailsView extends GetView<OldProjectDetailsController> {
  const OldProjectDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final project = controller.project;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text(l10n.artisanProjectDetails)),
      body: project == null
          ? EmptyState(
              title: l10n.artisanProjectNotFound,
              message: l10n.artisanProjectUnavailable,
            )
          : ListView(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
              children: [
                _Gallery(project: project, controller: controller),
                SizedBox(height: 16.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        project.title,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 140.w),
                      child: _StatusChip(status: project.status),
                    ),
                  ],
                ),
                if (project.description != null &&
                    project.description!.trim().isNotEmpty) ...[
                  SizedBox(height: 8.h),
                  Text(
                    project.description!,
                    style: TextStyle(
                      fontSize: 13.sp,
                      height: 1.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
                SizedBox(height: 16.h),
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: artisanCardDecoration(),
                  child: Row(
                    children: [
                      Expanded(
                        child: _DateBlock(
                          label: l10n.artisanStart,
                          value: project.startedAt,
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 36.h,
                        color: AppColors.border,
                      ),
                      Expanded(
                        child: _DateBlock(
                          label: l10n.artisanEnd,
                          value: project.completedAt,
                        ),
                      ),
                    ],
                  ),
                ),
                if (project.rating != null ||
                    (project.review?.trim().isNotEmpty ?? false)) ...[
                  SizedBox(height: 16.h),
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: artisanCardDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.artisanCustomerReview,
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        if (project.rating != null) ...[
                          SizedBox(height: 6.h),
                          Row(
                            children: [
                              StarRow(rating: project.rating!, size: 18),
                              SizedBox(width: 6.w),
                              Text(
                                Formatters.rating(project.rating),
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                        if (project.review?.trim().isNotEmpty ?? false) ...[
                          SizedBox(height: 8.h),
                          Text(
                            project.review!,
                            style: TextStyle(
                              fontSize: 13.sp,
                              height: 1.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _Gallery extends StatelessWidget {
  const _Gallery({required this.project, required this.controller});

  final ArtisanProject project;
  final OldProjectDetailsController controller;

  void _openFullScreen(String url) => Get.dialog(
    Dialog.fullscreen(
      backgroundColor: Colors.black,
      child: Stack(
        children: [
          Positioned.fill(
            child: InteractiveViewer(
              child: AppNetworkImage(url: url, fit: BoxFit.contain),
            ),
          ),
          PositionedDirectional(
            top: 8,
            end: 8,
            child: SafeArea(
              child: IconButton(
                tooltip: l10n.artisanClose,
                onPressed: Get.back,
                icon: const Icon(Icons.close_rounded, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final photos = project.photos;
    if (photos.isEmpty) {
      return AppNetworkImage(
        url: null,
        width: double.infinity,
        height: 220.h,
        radius: 14.r,
      );
    }
    return Column(
      children: [
        SizedBox(
          height: 220.h,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14.r),
            child: PageView.builder(
              itemCount: photos.length,
              onPageChanged: (index) => controller.photoIndex.value = index,
              itemBuilder: (_, index) => GestureDetector(
                onTap: () => _openFullScreen(photos[index]),
                child: AppNetworkImage(
                  url: photos[index],
                  width: double.infinity,
                  height: 220.h,
                ),
              ),
            ),
          ),
        ),
        if (photos.length > 1) ...[
          SizedBox(height: 10.h),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(photos.length, (index) {
                final active = index == controller.photoIndex.value;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: EdgeInsets.symmetric(horizontal: 3.w),
                  width: active ? 18.w : 6.w,
                  height: 6.h,
                  decoration: BoxDecoration(
                    color: active ? AppColors.primary : AppColors.border,
                    borderRadius: BorderRadius.circular(3.r),
                  ),
                );
              }),
            ),
          ),
        ],
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final String? status;

  @override
  Widget build(BuildContext context) {
    final value = (status == null || status!.isEmpty)
        ? 'completed'
        : status!.toLowerCase();
    final label = switch (value) {
      'completed' => l10n.artisanStatusCompleted,
      'paid_out' => l10n.artisanStatusPaidOut,
      _ => value.replaceAll('_', ' '),
    };
    final color = value == 'completed' || value == 'paid_out'
        ? AppColors.success
        : AppColors.warning;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label.isEmpty ? label : label[0].toUpperCase() + label.substring(1),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}

class _DateBlock extends StatelessWidget {
  const _DateBlock({required this.label, required this.value});

  final String label;
  final DateTime? value;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        label,
        style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
      ),
      SizedBox(height: 4.h),
      Text(
        Formatters.dateTime(value),
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    ],
  );
}
