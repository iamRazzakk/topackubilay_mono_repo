import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/view_state.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_dropdown.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../data/models/service_category_model.dart';
import '../controllers/asset_form_controller.dart';
import 'widgets/planner_widgets.dart';

/// Add / edit an asset in the planner.
class AssetFormView extends GetView<AssetFormController> {
  const AssetFormView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      title: Text(controller.isEditing ? 'Edit asset' : 'Add asset'),
    ),
    body: SafeArea(
      child: Form(
        key: controller.formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            Obx(
              () => AppTextField(
                controller: controller.nameController,
                label: 'Asset name',
                hint: 'e.g. Gas boiler, Roof, Heat pump',
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                validator: controller.validateName,
                errorText: controller.serverErrors['name'],
                onChanged: (_) => controller.serverErrors.remove('name'),
              ),
            ),
            SizedBox(height: 16.h),
            _CategoryField(),
            SizedBox(height: 16.h),
            const _Label('Type'),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: AssetFormController.kindAnnual,
                      label: Text('Annual'),
                      icon: Icon(Icons.event_repeat_rounded),
                    ),
                    ButtonSegment(
                      value: AssetFormController.kindDispatch,
                      label: Text('Dispatch'),
                      icon: Icon(Icons.flash_on_rounded),
                    ),
                  ],
                  selected: {controller.kind.value},
                  showSelectedIcon: false,
                  onSelectionChanged: (value) =>
                      controller.setKind(value.first),
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: AppColors.primarySoft,
                    selectedForegroundColor: AppColors.primary,
                  ),
                ),
              ),
            ),
            SizedBox(height: 6.h),
            Obx(
              () => Text(
                controller.isAnnual
                    ? 'Yearly inspection: we remind you and providers before the date.'
                    : 'One-off request: providers near you are notified now.',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            Obx(
              () => controller.isAnnual
                  ? Padding(
                      padding: EdgeInsets.only(top: 16.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 3,
                            child: AppDropdown<int>(
                              key: ValueKey('month-${controller.month.value}'),
                              label: 'Month',
                              hint: 'Month',
                              items: List.generate(12, (index) => index + 1),
                              value: controller.month.value,
                              itemLabel: Formatters.monthName,
                              onChanged: controller.setMonth,
                              validator: controller.validateMonth,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            flex: 2,
                            child: AppDropdown<int>(
                              key: ValueKey(
                                'day-${controller.month.value}-${controller.day.value}',
                              ),
                              label: 'Day',
                              hint: 'Day',
                              items: List.generate(
                                controller.daysInMonth,
                                (index) => index + 1,
                              ),
                              value: controller.day.value,
                              itemLabel: (day) => '$day',
                              onChanged: (value) =>
                                  controller.day.value = value,
                              validator: controller.validateDay,
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            SizedBox(height: 16.h),
            const _Label('Urgency'),
            Obx(
              () => Wrap(
                spacing: 8.w,
                children: [
                  for (final level in AssetFormController.urgencies)
                    ChoiceChip(
                      label: Text(urgencyLabel(level)),
                      selected: controller.urgency.value == level,
                      showCheckmark: false,
                      onSelected: (_) => controller.urgency.value = level,
                      avatar: Icon(
                        Icons.circle,
                        size: 10.sp,
                        color: AppColors.urgency(level),
                      ),
                      selectedColor: AppColors.urgency(
                        level,
                      ).withValues(alpha: 0.15),
                      backgroundColor: AppColors.surface,
                      side: BorderSide(
                        color: controller.urgency.value == level
                            ? AppColors.urgency(level)
                            : AppColors.border,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Obx(
              () => AppTextField(
                controller: controller.descriptionController,
                label: 'Description',
                hint: 'Brand, model, age, what needs to be done...',
                maxLines: 4,
                maxLength: 2000,
                textCapitalization: TextCapitalization.sentences,
                errorText: controller.serverErrors['description'],
              ),
            ),
            SizedBox(height: 8.h),
            Obx(
              () => AppTextField(
                controller: controller.addressController,
                label: 'Address',
                hint: 'Street, number, postcode, city',
                prefixIcon: Icons.location_on_outlined,
                keyboardType: TextInputType.streetAddress,
                maxLength: 300,
                errorText: controller.serverErrors['address'],
              ),
            ),
            SizedBox(height: 8.h),
            const _Label('Photos'),
            const _Photos(),
            SizedBox(height: 24.h),
            Obx(
              () => AppButton(
                label: controller.isEditing ? 'Save changes' : 'Add asset',
                isLoading: controller.isSaving.value,
                onPressed: controller.save,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _CategoryField extends GetView<AssetFormController> {
  @override
  Widget build(BuildContext context) => Obx(() {
    switch (controller.categoriesState.status.value) {
      case ViewStatus.loading:
        return AppShimmer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SkeletonBox(width: 80.w, height: 12.h),
              SizedBox(height: 6.h),
              SkeletonBox(height: 50.h, radius: 12),
            ],
          ),
        );
      case ViewStatus.error:
        return Row(
          children: [
            Expanded(
              child: Text(
                'Could not load categories.',
                style: TextStyle(fontSize: 13.sp, color: AppColors.danger),
              ),
            ),
            TextButton(
              onPressed: controller.loadCategories,
              child: const Text('Retry'),
            ),
          ],
        );
      case ViewStatus.empty:
      case ViewStatus.success:
        final selected = controller.categories.firstWhereOrNull(
          (c) => c.id == controller.categoryId.value,
        );
        return AppDropdown<ServiceCategoryModel>(
          label: 'Category',
          hint: 'Choose a category',
          items: controller.categories,
          value: selected,
          itemLabel: (category) => category.name,
          onChanged: (value) => controller.categoryId.value = value?.id,
          validator: controller.validateCategory,
        );
    }
  });
}

class _Photos extends GetView<AssetFormController> {
  const _Photos();

  @override
  Widget build(BuildContext context) => Obx(() {
    final tiles = <Widget>[
      for (var i = 0; i < controller.existingKeys.length; i++)
        _PhotoTile(
          image: AppNetworkImage(
            url: controller.existingImages[i],
            width: 96.r,
            height: 96.r,
          ),
          onRemove: () => controller.removeExisting(i),
        ),
      for (var i = 0; i < controller.newPhotos.length; i++)
        _PhotoTile(
          image: Image.file(
            File(controller.newPhotos[i].path),
            width: 96.r,
            height: 96.r,
            fit: BoxFit.cover,
          ),
          onRemove: () => controller.removeNew(i),
        ),
      if (controller.photoCount < AssetFormController.maxPhotos)
        InkWell(
          onTap: controller.addPhotos,
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            width: 96.r,
            height: 96.r,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_a_photo_outlined,
                  color: AppColors.primary,
                  size: 24.sp,
                ),
                SizedBox(height: 4.h),
                Text(
                  'Add',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
    ];
    return Wrap(spacing: 10.w, runSpacing: 10.h, children: tiles);
  });
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({required this.image, required this.onRemove});

  final Widget image;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    children: [
      ClipRRect(borderRadius: BorderRadius.circular(12.r), child: image),
      Positioned(
        top: -6.r,
        right: -6.r,
        child: GestureDetector(
          onTap: onRemove,
          child: Container(
            padding: EdgeInsets.all(3.r),
            decoration: const BoxDecoration(
              color: AppColors.danger,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.close_rounded, size: 14.sp, color: Colors.white),
          ),
        ),
      ),
    ],
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: 6.h),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 13.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
      ),
    ),
  );
}
