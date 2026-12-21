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
}) =>
    Get.dialog<String>(
      _InputDialog(title: title, hint: hint, confirmLabel: confirmLabel, isRequired: isRequired, maxLines: maxLines),
    );

/// Owns its controller so it is disposed only after the dialog has fully closed.
class _InputDialog extends StatefulWidget {
  const _InputDialog({required this.title, this.hint, required this.confirmLabel, required this.isRequired, required this.maxLines});

  final String title;
  final String? hint;
  final String confirmLabel;
  final bool isRequired;
  final int maxLines;

  @override
  State<_InputDialog> createState() => _InputDialogState();
}

class _InputDialogState extends State<_InputDialog> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
        title: Text(widget.title, style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600)),
        content: Form(
          key: _formKey,
          child: TextFormField(
            controller: _controller,
            maxLines: widget.maxLines,
            autofocus: true,
            decoration: InputDecoration(hintText: widget.hint),
            validator: (value) => widget.isRequired && (value ?? '').trim().isEmpty ? 'This field is required' : null,
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) Get.back(result: _controller.text.trim());
            },
            child: Text(widget.confirmLabel, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      );
}
