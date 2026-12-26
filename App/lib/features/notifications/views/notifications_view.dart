import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/paged_list_view.dart';
import '../controllers/notifications_controller.dart';
import 'widgets/notification_tile.dart';
import '../../../core/l10n/l10n.dart';

class NotificationsView extends GetView<NotificationsController> {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    appBar: AppBar(
      title: Text(l10n.notificationsTitle),
      actions: [
        Obx(
          () => TextButton(
            onPressed:
                controller.unreadCount.value == 0 ||
                    controller.isMarkingAll.value
                ? null
                : controller.markAllRead,
            child: Text(l10n.notificationsMarkAllRead),
          ),
        ),
      ],
    ),
    body: PagedListView(
      list: controller.list,
      empty: EmptyState(
        title: l10n.notificationsEmptyTitle,
        message: l10n.notificationsEmptyMessage,
      ),
      itemBuilder: (_, notification, _) => Dismissible(
        key: ValueKey(notification.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: AlignmentDirectional.centerEnd,
          padding: EdgeInsetsDirectional.only(end: 20.w),
          decoration: BoxDecoration(
            color: AppColors.danger,
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Icon(
            Icons.delete_outline_rounded,
            color: Colors.white,
            semanticLabel: l10n.notificationsDelete,
          ),
        ),
        onDismissed: (_) => controller.delete(notification),
        child: NotificationTile(
          notification: notification,
          onTap: () => controller.open(notification),
        ),
      ),
    ),
  );
}
