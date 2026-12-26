import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/state_view.dart';
import '../../../data/models/job_model.dart';
import '../controllers/task_evidence_submit_controller.dart';
import 'widgets/agenda_job_card.dart';

/// Route TECHNICIAN_EVIDENCE — args `{'jobId': String}`. Returns `true` after a submit.
class TaskEvidenceSubmitView extends GetView<TaskEvidenceSubmitController> {
  const TaskEvidenceSubmitView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(title: Text(l10n.agendaEvidenceTitle)),
    body: StateView(
      state: controller.state,
      onRetry: controller.load,
      builder: (context) => Obx(() {
        final job = controller.job.value!;
        return RefreshIndicator(
          onRefresh: () => controller.load(refresh: true),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
            children: [
              _jobHeader(job),
              if (job.revisions.isNotEmpty) ...[
                SizedBox(height: 14.h),
                _revisions(job.revisions),
              ],
              if (job.evidence.isNotEmpty) ...[
                SizedBox(height: 14.h),
                for (final evidence in job.evidence.reversed) ...[
                  _previousEvidence(evidence),
                  SizedBox(height: 10.h),
                ],
              ],
              SizedBox(height: 14.h),
              if (controller.canSubmit)
                _form(context)
              else
                _Card(
                  child: Row(
                    children: [
                      Icon(
                        Icons.lock_outline_rounded,
                        size: 20.sp,
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: Text(
                          l10n.agendaEvidenceLocked,
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      }),
    ),
  );

  Widget _jobHeader(JobModel job) => _Card(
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
          SizedBox(height: 4.h),
          Text(
            job.customer!.name,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
          ),
        ],
      ],
    ),
  );

  Widget _revisions(List<JobRevision> revisions) => Container(
    padding: EdgeInsets.all(14.w),
    decoration: BoxDecoration(
      color: AppColors.warning.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(14.r),
      border: Border.all(color: AppColors.warning.withValues(alpha: 0.4)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.replay_rounded, size: 18.sp, color: AppColors.warning),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                l10n.agendaRevisionRequests,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
        for (final revision in revisions.reversed) ...[
          SizedBox(height: 10.h),
          Text(
            revision.text,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textPrimary),
          ),
          if (revision.createdAt != null)
            Text(
              Formatters.dateTime(revision.createdAt),
              style: TextStyle(fontSize: 11.sp, color: AppColors.textMuted),
            ),
        ],
      ],
    ),
  );

  Widget _previousEvidence(JobEvidence evidence) => _Card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.agendaSubmittedReport,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Text(
              Formatters.dateTime(evidence.submittedAt),
              style: TextStyle(fontSize: 11.sp, color: AppColors.textMuted),
            ),
          ],
        ),
        if ((evidence.summary ?? '').isNotEmpty) ...[
          SizedBox(height: 8.h),
          Text(
            l10n.agendaSummary,
            style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
          ),
          Text(
            evidence.summary!,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textPrimary),
          ),
        ],
        if ((evidence.note ?? '').isNotEmpty) ...[
          SizedBox(height: 8.h),
          Text(
            l10n.agendaNote,
            style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
          ),
          Text(
            evidence.note!,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textPrimary),
          ),
        ],
        if (evidence.photos.isNotEmpty) ...[
          SizedBox(height: 10.h),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 6.w,
            crossAxisSpacing: 6.w,
            children: [
              for (final url in evidence.photos)
                AppNetworkImage(url: url, radius: 8.r),
            ],
          ),
        ],
      ],
    ),
  );

  Widget _form(BuildContext context) => _Card(
    child: Form(
      key: controller.formKey,
      child: Obx(() {
        final photos = controller.photos;
        final uploading = controller.uploadingCount;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.agendaFormTitle,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 14.h),
            AppTextField(
              controller: controller.summaryController,
              label: l10n.agendaSummary,
              hint: l10n.agendaSummaryHint,
              maxLines: 4,
              minLines: 3,
              maxLength: 2000,
              textCapitalization: TextCapitalization.sentences,
              errorText: controller.fieldErrors['summary'],
              validator: (value) =>
                  Validators.required(value, l10n.agendaSummary),
            ),
            SizedBox(height: 10.h),
            AppTextField(
              controller: controller.noteController,
              label: l10n.agendaNoteOptional,
              hint: l10n.agendaNoteHint,
              maxLines: 3,
              minLines: 2,
              maxLength: 2000,
              textCapitalization: TextCapitalization.sentences,
              errorText: controller.fieldErrors['note'],
            ),
            SizedBox(height: 10.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.agendaPhotos,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  uploading > 0
                      ? l10n.agendaUploadingProgress(uploading, photos.length)
                      : '${photos.length}/${TaskEvidenceSubmitController.maxPhotos}',
                  style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8.w,
              crossAxisSpacing: 8.w,
              children: [
                for (final photo in photos) _photoTile(photo),
                if (photos.length < TaskEvidenceSubmitController.maxPhotos)
                  _addTile(context),
              ],
            ),
            SizedBox(height: 20.h),
            AppButton(
              label: l10n.agendaSaveReport,
              isLoading: controller.isSubmitting.value,
              onPressed: uploading > 0 ? null : controller.submit,
            ),
          ],
        );
      }),
    ),
  );

  Widget _photoTile(EvidencePhoto photo) => GestureDetector(
    onTap: () => controller.retry(photo),
    child: Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: Image.memory(photo.bytes, fit: BoxFit.cover),
        ),
        if (photo.isUploading || photo.failed)
          DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.black45,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Center(
              child: photo.isUploading
                  ? SizedBox(
                      width: 20.r,
                      height: 20.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Icon(
                      Icons.refresh_rounded,
                      color: Colors.white,
                      size: 22.sp,
                    ),
            ),
          ),
        if (!photo.isUploading)
          PositionedDirectional(
            top: 2,
            end: 2,
            child: GestureDetector(
              onTap: () => controller.removePhoto(photo),
              child: Container(
                padding: EdgeInsets.all(2.r),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.close_rounded,
                  size: 14.sp,
                  color: Colors.white,
                ),
              ),
            ),
          ),
      ],
    ),
  );

  Widget _addTile(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(10.r),
    onTap: () => _chooseSource(context),
    child: Container(
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.add_a_photo_outlined,
            color: AppColors.primary,
            size: 22.sp,
          ),
          SizedBox(height: 2.h),
          // One line: the square tile can't grow for a wrapped label.
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Text(
              l10n.agendaAddPhoto,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.sp,
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  void _chooseSource(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 8.h),
          ListTile(
            leading: const Icon(
              Icons.photo_camera_outlined,
              color: AppColors.primary,
            ),
            title: Text(l10n.agendaTakePhoto),
            onTap: () {
              Navigator.pop(sheetContext);
              controller.addFromCamera();
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.photo_library_outlined,
              color: AppColors.primary,
            ),
            title: Text(l10n.agendaChooseGallery),
            onTap: () {
              Navigator.pop(sheetContext);
              controller.addFromGallery();
            },
          ),
          SizedBox(height: 8.h),
        ],
      ),
    ),
  );
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(14.w),
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14.r),
      border: Border.all(color: AppColors.border),
    ),
    child: child,
  );
}
