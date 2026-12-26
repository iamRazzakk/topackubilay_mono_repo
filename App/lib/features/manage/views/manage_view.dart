import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/confirm_dialog.dart';
import '../../../core/widgets/state_view.dart';
import '../../../data/models/technician_profile_model.dart';
import '../controllers/manage_controller.dart';
import 'widgets/manage_section_card.dart';
import 'widgets/service_form_sheet.dart';

/// Technician bottom tab: operations, categories, services and verification.
class ManageView extends GetView<ManageController> {
  const ManageView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      title: Text(l10n.manageTitle),
      automaticallyImplyLeading: false,
      centerTitle: false,
    ),
    body: StateView(
      state: controller.state,
      onRetry: controller.load,
      builder: (context) => RefreshIndicator(
        onRefresh: () => controller.load(refresh: true),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
          children: [
            _hoursCard(context),
            SizedBox(height: 14.h),
            _zoneCard(),
            SizedBox(height: 14.h),
            _routeCard(),
            SizedBox(height: 14.h),
            _categoriesCard(),
            SizedBox(height: 14.h),
            _servicesCard(),
            SizedBox(height: 14.h),
            _verificationCard(),
          ],
        ),
      ),
    ),
  );

  Widget _hoursCard(BuildContext context) => ManageSectionCard(
    title: l10n.manageHoursTitle,
    subtitle: l10n.manageHoursSubtitle,
    icon: Icons.access_time_rounded,
    child: Obx(
      () => Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _TimeTile(
                  label: l10n.manageOpens,
                  value: controller.openHour.value,
                  onTap: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: controller.parseTime(
                        controller.openHour.value,
                      ),
                    );
                    if (picked != null) controller.setOpenHour(picked);
                  },
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _TimeTile(
                  label: l10n.manageCloses,
                  value: controller.closeHour.value,
                  onTap: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: controller.parseTime(
                        controller.closeHour.value,
                      ),
                    );
                    if (picked != null) controller.setCloseHour(picked);
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          AppButton(
            label: l10n.manageSaveHours,
            height: 44.h,
            isLoading: controller.isSavingHours.value,
            onPressed: controller.saveHours,
          ),
        ],
      ),
    ),
  );

  Widget _zoneCard() => ManageSectionCard(
    title: l10n.manageZoneTitle,
    subtitle: l10n.manageZoneSubtitle,
    icon: Icons.radar_rounded,
    trailing: Obx(
      () => Text(
        l10n.manageDistanceKm(controller.dispatchZoneKm.value.round()),
        style: TextStyle(
          fontSize: 15.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
        ),
      ),
    ),
    child: Obx(
      () => Column(
        children: [
          Slider(
            value: controller.dispatchZoneKm.value,
            min: 1,
            max: 300,
            divisions: 299,
            label: l10n.manageDistanceKm(
              controller.dispatchZoneKm.value.round(),
            ),
            onChanged: controller.setDispatchZone,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.manageDistanceKm(1),
                style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted),
              ),
              Text(
                l10n.manageDistanceKm(300),
                style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          AppButton(
            label: l10n.manageSaveZone,
            height: 44.h,
            isLoading: controller.isSavingZone.value,
            onPressed: controller.saveZone,
          ),
        ],
      ),
    ),
  );

  Widget _routeCard() => ManageSectionCard(
    title: l10n.manageRouteTitle,
    subtitle: l10n.manageRouteSubtitle,
    icon: Icons.alt_route_rounded,
    child: Obx(
      () => Column(
        children: [
          SwitchListTile.adaptive(
            contentPadding: EdgeInsets.zero,
            value: controller.routeOpportunities.value,
            onChanged: (value) => controller.routeOpportunities.value = value,
            title: Text(
              l10n.manageRouteEnable,
              style: TextStyle(fontSize: 14.sp, color: AppColors.textPrimary),
            ),
          ),
          SizedBox(height: 8.h),
          AppButton(
            label: l10n.commonSave,
            height: 44.h,
            isLoading: controller.isSavingRoute.value,
            onPressed: controller.saveRoute,
          ),
        ],
      ),
    ),
  );

  Widget _categoriesCard() => ManageSectionCard(
    title: l10n.manageCategoriesTitle,
    subtitle: l10n.manageCategoriesSubtitle,
    icon: Icons.category_outlined,
    child: Obx(() {
      final categories = controller.allCategories;
      final selected = controller.selectedCategoryIds;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (categories.isEmpty)
            Text(
              l10n.manageNoCategories,
              style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
            )
          else
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                for (final category in categories)
                  FilterChip(
                    label: Text(category.name),
                    selected: selected.contains(category.id),
                    selectedColor: AppColors.primarySoft,
                    checkmarkColor: AppColors.primary,
                    onSelected: (value) =>
                        controller.toggleCategory(category.id, value),
                  ),
              ],
            ),
          SizedBox(height: 14.h),
          AppButton(
            label: l10n.manageSaveCategories,
            height: 44.h,
            isLoading: controller.isSavingCategories.value,
            onPressed: controller.saveCategories,
          ),
        ],
      );
    }),
  );

  Widget _servicesCard() => ManageSectionCard(
    title: l10n.manageServicesTitle,
    subtitle: l10n.manageServicesSubtitle,
    icon: Icons.handyman_outlined,
    child: Obx(() {
      final services = controller.services;
      return Column(
        children: [
          if (services.isEmpty)
            Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Text(
                l10n.manageNoServices,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          for (final service in services) _serviceTile(service),
          SizedBox(height: 8.h),
          AppButton(
            label: l10n.manageAddService,
            icon: Icons.add_rounded,
            height: 44.h,
            variant: AppButtonVariant.outline,
            onPressed: () =>
                ServiceFormSheet.show(onSubmit: controller.saveService),
          ),
        ],
      );
    }),
  );

  Widget _serviceTile(TechnicianService service) {
    final deleting = controller.deletingServiceId.value == service.id;
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        Formatters.euro(service.price),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Flexible(
                      child: _Pill(
                        label: service.isEmergency
                            ? l10n.manageLevelEmergency
                            : l10n.manageLevelRegular,
                        color: service.isEmergency
                            ? AppColors.danger
                            : AppColors.info,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.manageEdit,
            icon: Icon(
              Icons.edit_outlined,
              size: 20.sp,
              color: AppColors.textSecondary,
            ),
            onPressed: () => ServiceFormSheet.show(
              service: service,
              onSubmit: ({required name, required price, required level}) =>
                  controller.saveService(
                    existing: service,
                    name: name,
                    price: price,
                    level: level,
                  ),
            ),
          ),
          deleting
              ? Padding(
                  padding: EdgeInsets.all(12.r),
                  child: SizedBox(
                    width: 18.r,
                    height: 18.r,
                    child: const CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              : IconButton(
                  tooltip: l10n.manageDelete,
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    size: 20.sp,
                    color: AppColors.danger,
                  ),
                  onPressed: () async {
                    final confirmed = await showConfirmDialog(
                      title: l10n.manageDeleteServiceTitle,
                      message: l10n.manageDeleteServiceMessage(service.name),
                      confirmLabel: l10n.manageDelete,
                      destructive: true,
                    );
                    if (confirmed) await controller.removeService(service);
                  },
                ),
        ],
      ),
    );
  }

  Widget _verificationCard() => ManageSectionCard(
    title: l10n.manageVerificationTitle,
    subtitle: l10n.manageVerificationSubtitle,
    icon: Icons.verified_user_outlined,
    trailing: Obx(
      () => _statusPill(
        controller.me.value?.profile.verificationStatus ?? 'pending',
      ),
    ),
    child: Obx(() {
      final reason = controller.profile?.rejectionReason;
      final status = controller.profile?.verificationStatus;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (status == 'rejected' && reason != null && reason.isNotEmpty) ...[
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: AppColors.danger.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                reason,
                style: TextStyle(fontSize: 13.sp, color: AppColors.danger),
              ),
            ),
            SizedBox(height: 12.h),
          ],
          AppTextField(
            controller: controller.vatController,
            label: l10n.manageVatLabel,
            hint: 'BE0123456789',
            textCapitalization: TextCapitalization.characters,
            prefixIcon: Icons.receipt_long_outlined,
          ),
          SizedBox(height: 10.h),
          AppButton(
            label: l10n.manageSaveVat,
            height: 44.h,
            isLoading: controller.isSavingVat.value,
            onPressed: controller.saveVat,
          ),
          SizedBox(height: 16.h),
          Text(
            l10n.manageCbeDocument,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 6.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.description_outlined,
                  size: 22.sp,
                  color: AppColors.primary,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    controller.cbeDocumentName.value ?? l10n.manageNoDocument,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: controller.cbeDocumentName.value == null
                          ? AppColors.textMuted
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
          AppButton(
            label: l10n.manageUploadNew,
            icon: Icons.upload_file_rounded,
            height: 44.h,
            variant: AppButtonVariant.outline,
            isLoading: controller.isUploadingCbe.value,
            onPressed: controller.uploadCbe,
          ),
        ],
      );
    }),
  );

  Widget _statusPill(String status) {
    final (label, color) = switch (status) {
      'active' ||
      'approved' ||
      'verified' => (l10n.manageStatusVerified, AppColors.success),
      'blocked' => (l10n.manageStatusBlocked, AppColors.danger),
      'rejected' => (l10n.manageStatusRejected, AppColors.danger),
      _ => (l10n.manageStatusPending, AppColors.warning),
    };
    return _Pill(label: label, color: color);
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: Text(
      label,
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

class _TimeTile extends StatelessWidget {
  const _TimeTile({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12.r),
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(Icons.schedule_rounded, size: 18.sp, color: AppColors.primary),
          SizedBox(width: 8.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
