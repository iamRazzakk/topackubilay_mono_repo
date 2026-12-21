import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_dropdown.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../data/models/review_models.dart';
import '../controllers/my_rating_controller.dart';
import 'widgets/profile_widgets.dart';

class MyRatingView extends GetView<MyRatingController> {
  const MyRatingView({super.key});

  void _openAppeal(BuildContext context, ReviewModel review) {
    controller.prepareAppeal();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (sheet) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(sheet).viewInsets.bottom,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Form(
              key: controller.appealFormKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Appeal review',
                    style: TextStyle(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    'Tell us why this review should be checked by our team.',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Obx(
                    () => AppDropdown<String>(
                      label: 'Reason',
                      hint: 'Choose a reason',
                      items: AppStrings.appealReasons.keys.toList(),
                      value: controller.appealCategory.value,
                      itemLabel: (key) => AppStrings.appealReasons[key] ?? key,
                      onChanged: (value) =>
                          controller.appealCategory.value = value,
                      validator: controller.validateCategory,
                    ),
                  ),
                  SizedBox(height: 14.h),
                  AppTextField(
                    controller: controller.descriptionController,
                    label: 'Description (optional)',
                    hint: 'Add details for the moderator',
                    maxLines: 4,
                    minLines: 3,
                    maxLength: 1000,
                    keyboardType: TextInputType.multiline,
                    textCapitalization: TextCapitalization.sentences,
                    validator: controller.validateDescription,
                  ),
                  SizedBox(height: 16.h),
                  Obx(
                    () => AppButton(
                      label: 'Submit appeal',
                      isLoading: controller.isSubmittingAppeal.value,
                      onPressed: () async {
                        final sent = await controller.submitAppeal(review);
                        if (sent && sheet.mounted) Navigator.of(sheet).pop();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('My rating'),
      actions: [
        TextButton.icon(
          onPressed: () => Get.toNamed(Routes.APPEAL_STATUS),
          icon: const Icon(Icons.gavel_rounded, size: 18),
          label: const Text('Appeals'),
        ),
      ],
    ),
    body: Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 16.w, 16.w, 0),
          child: Obx(() {
            final rating = controller.rating;
            return ProfileCard(
              child: Row(
                children: [
                  Text(
                    Formatters.rating(rating.average),
                    style: TextStyle(
                      fontSize: 36.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StarRow(rating: rating.average, size: 22),
                      SizedBox(height: 4.h),
                      Text(
                        '${rating.count} review${rating.count == 1 ? '' : 's'}',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ),
        Expanded(
          child: PagedListView<ReviewModel>(
            list: controller.reviews,
            empty: const EmptyState(
              title: 'No reviews yet',
              message: 'Reviews from completed jobs appear here.',
            ),
            itemBuilder: (context, review, _) => _ReviewCard(
              review: review,
              onAppeal: () => _openAppeal(context, review),
            ),
          ),
        ),
      ],
    ),
  );
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.review, required this.onAppeal});

  final ReviewModel review;
  final VoidCallback onAppeal;

  @override
  Widget build(BuildContext context) {
    final appeal = review.appeal;
    return ProfileCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AppAvatar(
                url: review.author.avatar,
                name: review.author.name,
                size: 40.r,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.author.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      Formatters.date(review.createdAt),
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              StarRow(rating: review.rating, size: 15),
            ],
          ),
          if ((review.text ?? '').isNotEmpty) ...[
            SizedBox(height: 10.h),
            Text(
              review.text!,
              style: TextStyle(
                fontSize: 13.sp,
                height: 1.45,
                color: AppColors.textPrimary,
              ),
            ),
          ],
          SizedBox(height: 10.h),
          Row(
            children: [
              if (appeal != null)
                StatusChip(
                  label: 'Appeal: ${_appealLabel(appeal.status)}',
                  color: StatusChip.colorFor(appeal.status),
                ),
              const Spacer(),
              if (review.canAppeal)
                TextButton.icon(
                  onPressed: onAppeal,
                  icon: const Icon(Icons.flag_outlined, size: 18),
                  label: const Text('Appeal'),
                ),
            ],
          ),
        ],
      ),
    );
  }

  static String _appealLabel(String status) => switch (status) {
    'open' => 'Under review',
    'review_removed' => 'Review removed',
    'dismissed' => 'Dismissed',
    _ => humanize(status),
  };
}
