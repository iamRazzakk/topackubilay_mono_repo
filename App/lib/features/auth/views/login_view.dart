import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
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
        title: 'Welcome back',
        subtitle: 'Sign in to continue',
        children: [
          Form(
            key: controller.formKey,
            child: AutofillGroup(
              child: Obx(() => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppTextField(
                        controller: controller.emailController,
                        label: 'Email',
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
                        label: 'Password',
                        hint: '••••••••',
                        prefixIcon: Icons.lock_outline_rounded,
                        isPassword: true,
                        textInputAction: TextInputAction.done,
                        autofillHints: const [AutofillHints.password],
                        validator: (value) => Validators.required(value, 'Password'),
                        errorText: controller.fieldErrors['password'],
                        onSubmitted: (_) => controller.login(),
                      ),
                    ],
                  )),
            ),
          ),
          SizedBox(height: 6.h),
          Row(
            children: [
              Obx(() => Checkbox(
                    value: controller.rememberMe.value,
                    activeColor: AppColors.primary,
                    onChanged: (value) => controller.rememberMe.value = value ?? false,
                  )),
              Text('Remember me', style: TextStyle(fontSize: 13.sp)),
              const Spacer(),
              TextButton(onPressed: () => Get.toNamed(Routes.FORGOT_PASSWORD), child: const Text('Forgot password?')),
            ],
          ),
          SizedBox(height: 12.h),
          Obx(() => AppButton(label: 'Sign in', isLoading: controller.isLoading.value, onPressed: controller.login)),
          SizedBox(height: 16.h),
          AuthSwitchLine(question: "Don't have an account?", action: 'Sign up', onTap: () => Get.toNamed(Routes.CHOOSE_ROLE)),
          TextButton(
            onPressed: () => Get.toNamed(Routes.PRIVACY_POLICIES),
            child: Text('Privacy & policies', style: TextStyle(fontSize: 12.sp, color: AppColors.textMuted)),
          ),
        ],
      );
}
