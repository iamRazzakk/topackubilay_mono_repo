import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/password_controller.dart';
import 'widgets/profile_widgets.dart';

class PasswordManageView extends GetView<PasswordController> {
  const PasswordManageView({super.key});

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !controller.forced,
    child: Scaffold(
      appBar: AppBar(
        title: Text(l10n.profileMenuPassword),
        automaticallyImplyLeading: !controller.forced,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Form(
            key: controller.formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Obx(() {
              final errors = controller.fieldErrors;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (controller.forced) ...[
                    ProfileCard(
                      color: AppColors.warning.withValues(alpha: 0.08),
                      borderColor: AppColors.warning.withValues(alpha: 0.4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            color: AppColors.warning,
                            size: 22.sp,
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Text(
                              l10n.profileTempPasswordNotice,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: AppColors.textPrimary,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                  AppTextField(
                    controller: controller.currentController,
                    label: l10n.profileCurrentPassword,
                    hint: l10n.profileCurrentPasswordHint,
                    prefixIcon: Icons.lock_outline_rounded,
                    isPassword: true,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.password],
                    validator: controller.validateCurrentPassword,
                    errorText: errors['currentPassword'],
                  ),
                  SizedBox(height: 14.h),
                  AppTextField(
                    controller: controller.newController,
                    label: l10n.profileNewPassword,
                    hint: l10n.profileNewPasswordHint,
                    prefixIcon: Icons.lock_reset_rounded,
                    isPassword: true,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.newPassword],
                    validator: controller.validatePassword,
                    errorText: errors['newPassword'],
                  ),
                  SizedBox(height: 14.h),
                  AppTextField(
                    controller: controller.confirmController,
                    label: l10n.profileConfirmNewPassword,
                    hint: l10n.profileConfirmNewPasswordHint,
                    prefixIcon: Icons.lock_reset_rounded,
                    isPassword: true,
                    textInputAction: TextInputAction.done,
                    validator: controller.validateConfirmPassword,
                    onSubmitted: (_) => controller.submit(),
                  ),
                  SizedBox(height: 28.h),
                  AppButton(
                    label: l10n.profileUpdatePassword,
                    isLoading: controller.isSaving.value,
                    onPressed: controller.submit,
                  ),
                ],
              );
            }),
          ),
        ),
      ),
    ),
  );
}
