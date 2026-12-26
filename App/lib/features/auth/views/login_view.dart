import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/login_controller.dart';
import 'widgets/auth_scaffold.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) => AuthScaffold(
    title: l10n.authLoginTitle,
    subtitle: l10n.authLoginSubtitle,
    children: [
      Form(
        key: controller.formKey,
        child: AutofillGroup(
          child: Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  controller: controller.emailController,
                  label: l10n.authEmail,
                  hint: 'you@example.com',
                  prefixIcon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  validator: Validators.email,
                  errorText: controller.fieldErrors['email'],
                ),
                SizedBox(height: 14.h),
                AppTextField(
                  controller: controller.passwordController,
                  label: l10n.authPassword,
                  hint: '••••••••',
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  validator: (value) =>
                      Validators.required(value, l10n.authPassword),
                  errorText: controller.fieldErrors['password'],
                  onSubmitted: (_) => controller.login(),
                ),
              ],
            ),
          ),
        ),
      ),
      SizedBox(height: 6.h),
      // Wrap: "Forgot password?" moves to its own line when the translated
      // labels don't fit next to each other.
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Obx(
                () => Checkbox(
                  value: controller.rememberMe.value,
                  activeColor: AppColors.primary,
                  onChanged: (value) =>
                      controller.rememberMe.value = value ?? false,
                ),
              ),
              Flexible(
                child: Text(
                  l10n.authRememberMe,
                  style: TextStyle(fontSize: 13.sp),
                ),
              ),
            ],
          ),
          TextButton(
            onPressed: () => Get.toNamed(Routes.FORGOT_PASSWORD),
            child: Text(l10n.authForgotPasswordTitle),
          ),
        ],
      ),
      SizedBox(height: 12.h),
      Obx(
        () => AppButton(
          label: l10n.authSignIn,
          isLoading: controller.isLoading.value,
          onPressed: controller.login,
        ),
      ),
      SizedBox(height: 16.h),
      AuthSwitchLine(
        question: l10n.authNoAccount,
        action: l10n.authSignUp,
        onTap: () => Get.toNamed(Routes.CHOOSE_ROLE),
      ),
      TextButton(
        onPressed: () => Get.toNamed(Routes.PRIVACY_POLICIES),
        child: Text(
          l10n.authPrivacyPolicies,
          style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted),
        ),
      ),
    ],
  );
}
