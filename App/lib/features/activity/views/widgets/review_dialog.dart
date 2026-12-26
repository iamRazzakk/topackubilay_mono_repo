import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/app_loader.dart';

/// 5 stars + optional text. [onSubmit] returns true when saved; the dialog then closes.
class ReviewDialog extends StatefulWidget {
  const ReviewDialog({super.key, required this.onSubmit});

  final Future<bool> Function(int rating, String text) onSubmit;

  @override
  State<ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<ReviewDialog> {
  final _text = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  int _rating = 0;
  bool _saving = false;
  bool _showRatingError = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_rating == 0) {
      setState(() => _showRatingError = true);
      return;
    }
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final saved = await widget.onSubmit(_rating, _text.text);
    if (!mounted) return;
    if (saved) {
      Get.back();
    } else {
      setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    // Scrolls when the keyboard leaves too little room on small phones.
    scrollable: true,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    title: Text(
      l10n.activityRateTitle,
      style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600),
    ),
    content: Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Five 48px star buttons don't fit a narrow dialog: scale them down.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var star = 1; star <= 5; star++)
                  IconButton(
                    onPressed: _saving
                        ? null
                        : () => setState(() {
                            _rating = star;
                            _showRatingError = false;
                          }),
                    icon: Icon(
                      star <= _rating
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: AppColors.star,
                      size: 32.sp,
                    ),
                  ),
              ],
            ),
          ),
          if (_showRatingError)
            Text(
              l10n.activityChooseRating,
              style: TextStyle(fontSize: 12.sp, color: AppColors.danger),
            ),
          SizedBox(height: 8.h),
          TextFormField(
            controller: _text,
            maxLines: 4,
            maxLength: 1000,
            enabled: !_saving,
            decoration: InputDecoration(hintText: l10n.activityReviewHint),
          ),
        ],
      ),
    ),
    actions: _saving
        ? [
            const Padding(
              padding: EdgeInsets.all(8),
              child: AppLoader(size: 22),
            ),
          ]
        : [
            TextButton(onPressed: Get.back, child: Text(l10n.commonCancel)),
            TextButton(
              onPressed: _submit,
              child: Text(
                l10n.activitySubmit,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
  );
}
