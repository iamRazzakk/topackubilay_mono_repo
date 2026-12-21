import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/forgot_password_controller.dart';
import 'widgets/auth_scaffold.dart';

class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) => AuthScaffold(
        title: 'Forgot password?',
        subtitle: "Enter your email and we'll send you a 6-digit code.",
        showBack: true,
        children: [
          Form(
            key: controller.emailFormKey,
            child: AppTextField(
              controller: controller.emailController,
              label: 'Email',
              hint: 'you@example.com',
              prefixIcon: Icons.mail_outline_rounded,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
              onSubmitted: (_) => controller.sendCode(),
            ),
          ),
          SizedBox(height: 24.h),
          Obx(() => AppButton(label: 'Send code', isLoading: controller.isSending.value, onPressed: controller.sendCode)),
        ],
      );
}
