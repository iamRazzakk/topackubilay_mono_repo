import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/app_network_image.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/state_view.dart';
import '../controllers/chat_controller.dart';
import 'widgets/chat_input_bar.dart';
import 'widgets/message_bubble.dart';
import '../../../core/l10n/l10n.dart';

/// Route `CHAT_CONVERSATION`, arguments `{'conversationId': String, 'title'?: String}`.
class ChatConversationView extends GetView<ChatController> {
  const ChatConversationView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      titleSpacing: 0,
      title: Obx(() {
        final conversation = controller.conversation.value;
        final name = controller.headerTitle;
        final subtitle = controller.otherIsTyping.value
            ? l10n.chatTyping
            : [
                if ((conversation?.title ?? '').isNotEmpty) conversation!.title,
                if ((conversation?.category ?? '').isNotEmpty &&
                    conversation!.category != conversation.title)
                  conversation.category!,
              ].join(' · ');
        return Row(
          children: [
            AppAvatar(
              url: conversation?.counterpart.avatar,
              name: name,
              size: 38.r,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name.isEmpty ? l10n.chatConversationFallback : name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle.isNotEmpty)
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: controller.otherIsTyping.value
                            ? AppColors.success
                            : AppColors.textSecondary,
                        fontStyle: controller.otherIsTyping.value
                            ? FontStyle.italic
                            : FontStyle.normal,
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      }),
    ),
    body: Column(
      children: [
        Expanded(
          child: StateView(
            state: controller.state,
            onRetry: controller.load,
            skeleton: const _MessagesSkeleton(),
            builder: (_) => Obx(() {
              final messages = controller.messages;
              final loadingOlder = controller.isLoadingOlder.value;
              if (messages.isEmpty) return const _EmptyConversation();
              return ListView.builder(
                controller: controller.scrollController,
                reverse: true,
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
                itemCount: messages.length + 1,
                itemBuilder: (_, index) {
                  if (index == messages.length) {
                    return loadingOlder
                        ? Padding(
                            padding: EdgeInsets.all(12.h),
                            child: const AppLoader(size: 22),
                          )
                        : const SizedBox.shrink();
                  }
                  final message = messages[index];
                  final older = index + 1 < messages.length
                      ? messages[index + 1]
                      : null;
                  final grouped =
                      older != null && older.senderId == message.senderId;
                  return Padding(
                    padding: EdgeInsets.only(top: grouped ? 4.h : 12.h),
                    child: MessageBubble(message: message),
                  );
                },
              );
            }),
          ),
        ),
        const ChatInputBar(),
      ],
    ),
  );
}

class _EmptyConversation extends StatelessWidget {
  const _EmptyConversation();

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: EdgeInsets.all(32.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: 48.sp,
            color: AppColors.textMuted,
          ),
          SizedBox(height: 12.h),
          Text(
            l10n.chatNoMessagesYet,
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 4.h),
          Text(
            l10n.chatEmptyMessage,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
          ),
        ],
      ),
    ),
  );
}

class _MessagesSkeleton extends StatelessWidget {
  const _MessagesSkeleton();

  @override
  Widget build(BuildContext context) => AppShimmer(
    child: ListView(
      reverse: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(16.w),
      children: [
        for (var i = 0; i < 8; i++)
          Align(
            alignment: i.isEven
                ? AlignmentDirectional.centerEnd
                : AlignmentDirectional.centerStart,
            child: Padding(
              padding: EdgeInsets.only(top: 12.h),
              child: SkeletonBox(
                width: (i % 3 == 0 ? 220 : 160).w,
                height: (i % 4 == 1 ? 64 : 40).h,
                radius: 16.r,
              ),
            ),
          ),
      ],
    ),
  );
}
