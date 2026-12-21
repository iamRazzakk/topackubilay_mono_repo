import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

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
      title: 'Create an account',
      subtitle: technician
          ? 'Technician account — reviewed by our team before activation'
          : 'Customer account',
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
                  label: technician ? 'Corporate email' : 'Email',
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
                  label: 'Full name',
                  hint: 'Jane Doe',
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
                    label: 'Corporate VAT',
                    hint: 'BE0123456789',
                    prefixIcon: Icons.badge_outlined,
                    textCapitalization: TextCapitalization.characters,
                    textInputAction: TextInputAction.next,
                    validator: Validators.vat,
                    errorText: errors['vatNumber'],
                  ),
                  SizedBox(height: 14.h),
                  Text(
                    'CBE security requirement',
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
                                  'Upload CBE document (PDF or image, max 10 MB)',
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
                      padding: EdgeInsets.only(top: 6.h, left: 12.w),
                      child: Text(
                        'The CBE document is required',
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
                  label: 'Password',
                  hint: 'At least 8 characters',
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  textInputAction: TextInputAction.next,
                  validator: Validators.password,
                  errorText: errors['password'],
                ),
                SizedBox(height: 14.h),
                AppTextField(
                  controller: controller.confirmController,
                  label: 'Confirm password',
                  hint: 'Repeat your password',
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
            label: 'Create An Account',
            isLoading: controller.isLoading.value,
            onPressed: controller.register,
          ),
        ),
        SizedBox(height: 8.h),
        AuthSwitchLine(
          question: 'Already have an account?',
          action: 'Sign in',
          onTap: () => Get.back(),
        ),
      ],
    );
  }
}
