import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../constants/app_colors.dart';
import '../l10n/l10n.dart';

/// Yes/no dialog. Returns true when confirmed. Labels default to "Confirm" / "Cancel" (translated).
Future<bool> showConfirmDialog({
  required String title,
  required String message,
  String? confirmLabel,
  String? cancelLabel,
  bool destructive = false,
}) async {
  final result = await Get.dialog<bool>(
    AlertDialog(
      // Long (translated) messages scroll instead of overflowing small screens.
      scrollable: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      title: Text(title, style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600)),
      content: Text(message, style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary)),
      actions: [
        TextButton(onPressed: () => Get.back(result: false), child: Text(cancelLabel ?? l10n.commonCancel)),
        TextButton(
          onPressed: () => Get.back(result: true),
          style: TextButton.styleFrom(foregroundColor: destructive ? AppColors.danger : AppColors.primary),
          child: Text(confirmLabel ?? l10n.coreConfirm, style: const TextStyle(fontWeight: FontWeight.w600)),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Dialog with one text field (reasons, notes). Returns the text or null. [confirmLabel] defaults to "Submit" (translated).
Future<String?> showInputDialog({
  required String title,
  String? hint,
  String? confirmLabel,
  bool isRequired = true,
  int maxLines = 3,
}) =>
    Get.dialog<String>(
      _InputDialog(title: title, hint: hint, confirmLabel: confirmLabel ?? l10n.coreSubmit, isRequired: isRequired, maxLines: maxLines),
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
        scrollable: true,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
        title: Text(widget.title, style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600)),
        content: Form(
          key: _formKey,
          child: TextFormField(
            controller: _controller,
            maxLines: widget.maxLines,
            autofocus: true,
            decoration: InputDecoration(hintText: widget.hint),
            validator: (value) => widget.isRequired && (value ?? '').trim().isEmpty ? l10n.coreFieldRequired : null,
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text(l10n.commonCancel)),
          TextButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) Get.back(result: _controller.text.trim());
            },
            child: Text(widget.confirmLabel, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      );
}
