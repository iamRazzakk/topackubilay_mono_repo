import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../../../data/models/chat_models.dart';
import '../controllers/chat_list_controller.dart';
import 'widgets/conversation_tile.dart';

/// Messages tab: every conversation of the signed-in user.
class ChatListView extends GetView<ChatListController> {
  const ChatListView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text('Messages', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600)),
          centerTitle: false,
          automaticallyImplyLeading: false,
        ),
        body: PagedListView<ConversationModel>(
          list: controller.conversations,
          padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
          separator: SizedBox(height: 10.h),
          skeleton: ListSkeleton(count: 7, itemHeight: 76, padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h)),
          empty: const EmptyState(
            title: 'No conversations yet',
            message: 'Your chats with customers and technicians will appear here.',
          ),
          itemBuilder: (_, conversation, _) => ConversationTile(
            conversation: conversation,
            onTap: () => controller.open(conversation),
          ),
        ),
      );
}
