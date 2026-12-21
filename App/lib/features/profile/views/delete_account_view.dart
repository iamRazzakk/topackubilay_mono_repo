import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/delete_account_controller.dart';
import 'widgets/profile_widgets.dart';

class DeleteAccountView extends GetView<DeleteAccountController> {
  const DeleteAccountView({super.key});

  static const _warnings = [
    'Your profile, photos and personal details will be permanently removed.',
    'Your job history, quotations and messages will no longer be accessible.',
    'Any active subscription will be cancelled.',
    'Pending payouts or open jobs may prevent deletion until they are settled.',
    'This action cannot be undone.',
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Delete account')),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ProfileCard(
              color: AppColors.danger.withValues(alpha: 0.06),
              borderColor: AppColors.danger.withValues(alpha: 0.35),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        color: AppColors.danger,
                        size: 24.sp,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'Before you continue',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.danger,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  for (final warning in _warnings)
                    Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 6.h),
                            child: Icon(
                              Icons.circle,
                              size: 6.sp,
                              color: AppColors.danger,
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Text(
                              warning,
                              style: TextStyle(fontSize: 13.sp, height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            AppTextField(
              controller: controller.confirmController,
              label: 'Type ${DeleteAccountController.confirmWord} to confirm',
              hint: DeleteAccountController.confirmWord,
              textCapitalization: TextCapitalization.characters,
              onChanged: controller.onConfirmChanged,
            ),
            SizedBox(height: 24.h),
            Obx(
              () => AppButton(
                label: 'Delete my account',
                variant: AppButtonVariant.danger,
                isLoading: controller.isDeleting.value,
                onPressed: controller.isConfirmed.value
                    ? controller.deleteAccount
                    : null,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
