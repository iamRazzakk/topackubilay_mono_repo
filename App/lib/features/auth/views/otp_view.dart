import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../controllers/forgot_password_controller.dart';
import 'widgets/auth_scaffold.dart';

class OtpView extends GetView<ForgotPasswordController> {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) => AuthScaffold(
        title: 'Reset password',
        subtitle: 'Enter the code sent to ${controller.emailController.text.trim()} and choose a new password.',
        showBack: true,
        children: [
          Form(
            key: controller.resetFormKey,
            child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(
                      controller: controller.codeController,
                      label: 'Verification code',
                      hint: '123456',
                      prefixIcon: Icons.pin_outlined,
                      keyboardType: TextInputType.number,
                      maxLength: 6,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: Validators.otp,
                      errorText: controller.fieldErrors['code'],
                    ),
                    SizedBox(height: 8.h),
                    AppTextField(
                      controller: controller.passwordController,
                      label: 'New password',
                      prefixIcon: Icons.lock_outline_rounded,
                      isPassword: true,
                      validator: Validators.password,
                      errorText: controller.fieldErrors['newPassword'],
                    ),
                    SizedBox(height: 14.h),
                    AppTextField(
                      controller: controller.confirmController,
                      label: 'Confirm new password',
                      prefixIcon: Icons.lock_outline_rounded,
                      isPassword: true,
                      validator: (value) => Validators.confirmPassword(value, controller.passwordController.text),
                    ),
                  ],
                )),
          ),
          SizedBox(height: 24.h),
          Obx(() => AppButton(label: 'Reset password', isLoading: controller.isResetting.value, onPressed: controller.resetPassword)),
          SizedBox(height: 8.h),
          Obx(() {
            final seconds = controller.resendIn.value;
            return TextButton(
              onPressed: seconds > 0 || controller.isSending.value ? null : () => controller.sendCode(resend: true),
              child: Text(seconds > 0 ? 'Resend code in ${seconds}s' : 'Resend code'),
            );
          }),
        ],
      );
}
