import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../data/models/job_model.dart';
import '../controllers/agenda_controller.dart';
import 'widgets/agenda_job_card.dart';

/// Bottom tab: "Planner" (technician) / "Assigned deployment" (employee).
class AgendaView extends GetView<AgendaController> {
  const AgendaView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      title: Text(controller.title),
      automaticallyImplyLeading: false,
      centerTitle: false,
    ),
    body: Column(
      children: [
        if (controller.isEmployee) _employeeHeader(),
        _segments(),
        Expanded(
          child: Obx(() {
            final index = controller.selected.value;
            return PagedListView<JobModel>(
              key: ValueKey(index),
              list: controller.lists[index],
              empty: EmptyState(
                title: AgendaController.segments[index].emptyTitle,
                message: l10n.agendaEmptyMessage,
              ),
              itemBuilder: (context, job, _) => Obx(
                () => AgendaJobCard(
                  job: job,
                  isStarting: controller.startingJobId.value == job.id,
                  onMap: () => controller.openMap(job),
                  onStart: () => controller.startJob(job),
                  onSubmitEvidence: () => controller.submitEvidence(job),
                  onChat: () => controller.openChat(job),
                ),
              ),
            );
          }),
        ),
      ],
    ),
  );

  Widget _employeeHeader() => Obx(() {
    final name = controller.userName;
    final skill = controller.userSkill;
    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 4.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          AppAvatar(url: controller.userAvatar, name: name, size: 44),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (skill != null && skill.isNotEmpty)
                  Text(
                    skill,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  });

  Widget _segments() => SizedBox(
    height: 52.h,
    child: Obx(() {
      final selected = controller.selected.value;
      return ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        itemCount: AgendaController.segments.length,
        separatorBuilder: (_, _) => SizedBox(width: 8.w),
        itemBuilder: (_, index) {
          final isSelected = index == selected;
          return ChoiceChip(
            label: Text(AgendaController.segments[index].label),
            selected: isSelected,
            showCheckmark: false,
            selectedColor: AppColors.primary,
            backgroundColor: AppColors.surface,
            side: BorderSide(
              color: isSelected ? AppColors.primary : AppColors.border,
            ),
            labelStyle: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : AppColors.textSecondary,
            ),
            onSelected: (_) => controller.selectSegment(index),
          );
        },
      );
    }),
  );
}
