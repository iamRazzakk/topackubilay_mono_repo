import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../controllers/notifications_controller.dart';
import 'widgets/notification_tile.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('Notifications'),
          actions: [
            Obx(() => TextButton(
                  onPressed: controller.unreadCount.value == 0 || controller.isMarkingAll.value
                      ? null
                      : controller.markAllRead,
                  child: const Text('Mark all read'),
                )),
          ],
        ),
        body: PagedListView(
          list: controller.list,
          empty: const EmptyState(
            title: 'No notifications',
            message: 'Updates about your jobs and messages will appear here.',
          ),
          itemBuilder: (_, notification, _) => Dismissible(
            key: ValueKey(notification.id),
            direction: DismissDirection.endToStart,
            background: Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: 20.w),
              decoration: BoxDecoration(color: AppColors.danger, borderRadius: BorderRadius.circular(14.r)),
              child: const Icon(Icons.delete_outline_rounded, color: Colors.white),
            ),
            onDismissed: (_) => controller.delete(notification),
            child: NotificationTile(notification: notification, onTap: () => controller.open(notification)),
          ),
        ),
      );
}
