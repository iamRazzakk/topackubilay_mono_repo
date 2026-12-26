import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../../data/models/chat_models.dart';
import '../../controllers/chat_controller.dart';
import 'quotation_card.dart';
import '../../../../core/l10n/l10n.dart';

class MessageBubble extends GetView<ChatController> {
  const MessageBubble({super.key, required this.message});

  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    if (message.sender == 'system') return _SystemMessage(message: message);

    final mine = controller.isMine(message);
    final text = message.text?.trim() ?? '';
    final images = message.attachments
        .where((attachment) => attachment.isImage)
        .toList();
    final files = message.attachments
        .where((attachment) => !attachment.isImage)
        .toList();
    final bubbleColor = mine ? AppColors.primary : AppColors.surface;
    final textColor = mine ? Colors.white : AppColors.textPrimary;
    final maxWidth = MediaQuery.sizeOf(context).width * 0.78;

    return Align(
      alignment: mine
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          crossAxisAlignment: mine
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            if (message.quotation != null) QuotationCard(message: message),
            for (final image in images)
              Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: GestureDetector(
                  onTap: () => _showImage(image.url),
                  child: AppNetworkImage(
                    url: image.url,
                    width: 220.w,
                    height: 220.w,
                    radius: 14.r,
                  ),
                ),
              ),
            for (final file in files)
              Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: ActionChip(
                  avatar: Icon(
                    Icons.insert_drive_file_outlined,
                    size: 18.sp,
                    color: AppColors.primary,
                  ),
                  label: Text(
                    file.name ?? l10n.chatAttachment,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13.sp),
                  ),
                  backgroundColor: AppColors.surface,
                  side: const BorderSide(color: AppColors.border),
                  onPressed: () => controller.openAttachment(file),
                ),
              ),
            if (text.isNotEmpty)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: bubbleColor,
                  border: mine ? null : Border.all(color: AppColors.border),
                  borderRadius: BorderRadiusDirectional.only(
                    topStart: Radius.circular(16.r),
                    topEnd: Radius.circular(16.r),
                    bottomStart: Radius.circular(mine ? 16.r : 4.r),
                    bottomEnd: Radius.circular(mine ? 4.r : 16.r),
                  ),
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: textColor,
                    height: 1.35,
                  ),
                ),
              ),
            SizedBox(height: 3.h),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  Formatters.time(message.createdAt),
                  style: TextStyle(fontSize: 10.sp, color: AppColors.textMuted),
                ),
                if (mine) ...[
                  SizedBox(width: 4.w),
                  Icon(
                    message.isRead
                        ? Icons.done_all_rounded
                        : Icons.done_rounded,
                    size: 14.sp,
                    color: message.isRead
                        ? AppColors.info
                        : AppColors.textMuted,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showImage(String? url) {
    if (url == null || url.isEmpty) return;
    Get.dialog<void>(
      Dialog(
        backgroundColor: Colors.black,
        insetPadding: EdgeInsets.all(12.r),
        child: Stack(
          children: [
            InteractiveViewer(
              child: AppNetworkImage(url: url, fit: BoxFit.contain),
            ),
            PositionedDirectional(
              top: 4,
              end: 4,
              child: IconButton(
                tooltip: l10n.chatCloseImage,
                onPressed: () => Get.back<void>(),
                icon: const Icon(Icons.close_rounded, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SystemMessage extends StatelessWidget {
  const _SystemMessage({required this.message});

  final MessageModel message;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      if (message.quotation != null) QuotationCard(message: message),
      if ((message.text ?? '').isNotEmpty)
        Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.divider,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              message.text!,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
            ),
          ),
        ),
    ],
  );
}
