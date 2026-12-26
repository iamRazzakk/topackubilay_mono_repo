import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../controllers/chat_controller.dart';
import 'quotation_sheet.dart';
import '../../../../core/l10n/l10n.dart';

class ChatInputBar extends GetView<ChatController> {
  const ChatInputBar({super.key});

  void _openQuotationSheet() {
    controller.resetQuoteForm();
    Get.bottomSheet<void>(
      const QuotationSheet(),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  void _chooseAttachment() {
    Get.bottomSheet<void>(
      SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.photo_library_outlined,
                  color: AppColors.primary,
                ),
                title: Text(l10n.chatPhotoLibrary),
                onTap: () {
                  Get.back<void>();
                  controller.sendPhoto();
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.photo_camera_outlined,
                  color: AppColors.primary,
                ),
                title: Text(l10n.chatTakePhoto),
                onTap: () {
                  Get.back<void>();
                  controller.sendPhoto(fromCamera: true);
                },
              ),
            ],
          ),
        ),
      ),
      backgroundColor: Colors.transparent,
    );
  }

  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      color: AppColors.surface,
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.h),
    child: SafeArea(
      top: false,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Obx(
            () => controller.isUploading.value
                ? Padding(
                    padding: EdgeInsets.all(12.r),
                    child: SizedBox(
                      width: 22.r,
                      height: 22.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: AppColors.primary,
                      ),
                    ),
                  )
                : IconButton(
                    tooltip: l10n.chatAttachPhoto,
                    onPressed: _chooseAttachment,
                    icon: const Icon(
                      Icons.attach_file_rounded,
                      color: AppColors.textSecondary,
                    ),
                  ),
          ),
          if (controller.isTechnician)
            IconButton(
              tooltip: l10n.chatSendQuotation,
              onPressed: _openQuotationSheet,
              icon: const Icon(
                Icons.request_quote_outlined,
                color: AppColors.primary,
              ),
            ),
          Expanded(
            child: TextField(
              controller: controller.textController,
              minLines: 1,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              style: TextStyle(fontSize: 14.sp),
              decoration: InputDecoration(
                hintText: l10n.chatMessageHint,
                isDense: true,
                filled: true,
                fillColor: AppColors.background,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14.w,
                  vertical: 10.h,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22.r),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22.r),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22.r),
                  borderSide: const BorderSide(color: AppColors.primary),
                ),
              ),
            ),
          ),
          SizedBox(width: 6.w),
          Obx(() {
            final enabled =
                controller.canSend.value && !controller.isSending.value;
            return Padding(
              padding: EdgeInsets.only(bottom: 2.h),
              child: Material(
                color: enabled ? AppColors.primary : AppColors.border,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: enabled ? controller.sendText : null,
                  child: SizedBox(
                    width: 42.r,
                    height: 42.r,
                    child: controller.isSending.value
                        ? Padding(
                            padding: EdgeInsets.all(11.r),
                            child: const CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : Icon(
                            Icons.send_rounded,
                            size: 20.sp,
                            color: Colors.white,
                          ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    ),
  );
}
