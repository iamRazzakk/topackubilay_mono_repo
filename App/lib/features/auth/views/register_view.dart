import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/register_controller.dart';
import 'widgets/auth_scaffold.dart';

class RegisterView extends GetView<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    final technician = controller.isTechnician;
    return AuthScaffold(
      title: l10n.authRegisterTitle,
      subtitle: technician
          ? l10n.authRegisterTechnicianSubtitle
          : l10n.authRegisterCustomerSubtitle,
      showBack: true,
      showLogo: false,
      children: [
        Form(
          key: controller.formKey,
          child: Obx(() {
            final errors = controller.fieldErrors;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: controller.emailController,
                  label: technician ? l10n.authCorporateEmail : l10n.authEmail,
                  hint: 'you@example.com',
                  prefixIcon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: Validators.email,
                  errorText: errors['email'],
                ),
                SizedBox(height: 14.h),
                AppTextField(
                  controller: controller.nameController,
                  label: l10n.authFullName,
                  hint: l10n.authFullNameHint,
                  prefixIcon: Icons.person_outline_rounded,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: Validators.fullName,
                  errorText: errors['name'],
                ),
                if (technician) ...[
                  SizedBox(height: 14.h),
                  AppTextField(
                    controller: controller.vatController,
                    label: l10n.authCorporateVat,
                    hint: 'BE0123456789',
                    prefixIcon: Icons.badge_outlined,
                    textCapitalization: TextCapitalization.characters,
                    textInputAction: TextInputAction.next,
                    validator: Validators.vat,
                    errorText: errors['vatNumber'],
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    l10n.authCbeRequirement,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  InkWell(
                    onTap: controller.pickCbe,
                    borderRadius: BorderRadius.circular(12.r),
                    child: Container(
                      padding: EdgeInsets.all(14.w),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: controller.cbeMissing.value
                              ? AppColors.danger
                              : AppColors.border,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            controller.cbeFileName.value == null
                                ? Icons.upload_file_rounded
                                : Icons.description_rounded,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: Text(
                              controller.cbeFileName.value ??
                                  l10n.authCbeUpload,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 13.sp),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (controller.cbeMissing.value)
                    Padding(
                      padding: EdgeInsetsDirectional.only(top: 6.h, start: 12.w),
                      child: Text(
                        l10n.authCbeRequired,
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: AppColors.danger,
                        ),
                      ),
                    ),
                ],
                SizedBox(height: 14.h),
                AppTextField(
                  controller: controller.passwordController,
                  label: l10n.authPassword,
                  hint: l10n.authPasswordHint,
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  textInputAction: TextInputAction.next,
                  validator: Validators.password,
                  errorText: errors['password'],
                ),
                SizedBox(height: 14.h),
                AppTextField(
                  controller: controller.confirmController,
                  label: l10n.authConfirmPassword,
                  hint: l10n.authConfirmPasswordHint,
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  validator: (value) => Validators.confirmPassword(
                    value,
                    controller.passwordController.text,
                  ),
                ),
              ],
            );
          }),
        ),
        SizedBox(height: 24.h),
        Obx(
          () => AppButton(
            label: l10n.authCreateAccountButton,
            isLoading: controller.isLoading.value,
            onPressed: controller.register,
          ),
        ),
        SizedBox(height: 8.h),
        AuthSwitchLine(
          question: l10n.authHaveAccount,
          action: l10n.authSignIn,
          onTap: () => Get.back(),
        ),
      ],
    );
  }
}
