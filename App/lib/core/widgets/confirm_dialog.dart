import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';

/// Yes/no dialog. Returns true when confirmed.
Future<bool> showConfirmDialog({
  required String title,
  required String message,
  String confirmLabel = 'Confirm',
  String cancelLabel = 'Cancel',
  bool destructive = false,
}) async {
  final result = await Get.dialog<bool>(
    AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(title, style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600)),
      content: Text(message, style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary)),
      actions: [
        TextButton(onPressed: () => Get.back(result: false), child: Text(cancelLabel)),
        TextButton(
          onPressed: () => Get.back(result: true),
          style: TextButton.styleFrom(foregroundColor: destructive ? AppColors.danger : AppColors.primary),
          child: Text(confirmLabel, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Dialog with one text field (reasons, notes). Returns the text or null.
Future<String?> showInputDialog({
  required String title,
  String? hint,
  String confirmLabel = 'Submit',
  bool isRequired = true,
  int maxLines = 3,
}) async {
  final controller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final result = await Get.dialog<String>(
    AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(title, style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600)),
      content: Form(
        key: formKey,
        child: TextFormField(
          controller: controller,
          maxLines: maxLines,
          autofocus: true,
          decoration: InputDecoration(hintText: hint),
          validator: (value) => isRequired && (value ?? '').trim().isEmpty ? 'This field is required' : null,
        ),
      ),
      actions: [
        TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
        TextButton(
          onPressed: () {
            if (formKey.currentState!.validate()) Get.back(result: controller.text.trim());
          },
          child: Text(confirmLabel, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
      ],
    ),
  );
  controller.dispose();
  return result;
}
