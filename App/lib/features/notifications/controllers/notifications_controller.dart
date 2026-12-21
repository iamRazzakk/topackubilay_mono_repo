import 'dart:async';

import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/api_response.dart';
import '../../../core/services/session_service.dart';
import '../../../core/services/socket_service.dart';
import '../../../core/utils/helpers.dart';
import '../../../core/utils/paged_list.dart';
import '../../../data/models/notification_model.dart';
import '../../../data/repositories/notification_repository.dart';

/// Notification centre. No route arguments.
class NotificationsController extends GetxController {
  final NotificationRepository _repo = Get.find<NotificationRepository>();
  final SessionService _session = Get.find<SessionService>();
  final SocketService _socket = Get.find<SocketService>();

  final RxInt unreadCount = 0.obs;
  final RxBool isMarkingAll = false.obs;
  StreamSubscription<JsonMap>? _subscription;

  late final PagedList<NotificationModel> list = PagedList((page) async {
    final result = await _repo.list(page: page);
    if (page == 1) unreadCount.value = result.unreadCount;
    return result.page;
  });

  @override
  void onInit() {
    super.onInit();
    list.refresh();
    _subscription = _socket.onNotificationNew.listen(_onLive);
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }

  /// Payload: `{ notification }` (falls back to the payload itself).
  void _onLive(JsonMap payload) {
    final raw = asMapOrNull(payload['notification']) ?? payload;
    final notification = NotificationModel.fromJson(raw);
    if (notification.id.isEmpty ||
        list.items.any((n) => n.id == notification.id)) {
      return;
    }
    list.prepend(notification);
    if (!notification.isRead) unreadCount.value++;
  }

  Future<void> markAllRead() async {
    if (isMarkingAll.value) return;
    isMarkingAll.value = true;
    try {
      await _repo.markRead();
      list.items.assignAll(
        list.items.map((n) => n.isRead ? n : n.markedRead()),
      );
      unreadCount.value = 0;
    } on ApiException catch (error) {
      Helpers.showApiError(error);
    } finally {
      isMarkingAll.value = false;
    }
  }

  /// Swipe to delete: removed optimistically, restored on error.
  Future<void> delete(NotificationModel notification) async {
    final index = list.items.indexWhere((n) => n.id == notification.id);
    if (index == -1) return;
    list.removeWhere((n) => n.id == notification.id);
    if (!notification.isRead && unreadCount.value > 0) unreadCount.value--;
    try {
      await _repo.delete(notification.id);
    } on ApiException catch (error) {
      list.items.insert(index.clamp(0, list.items.length), notification);
      list.total.value += 1;
      if (!notification.isRead) unreadCount.value++;
      list.state.succeed();
      Helpers.showApiError(error);
    }
  }

  Future<void> open(NotificationModel notification) async {
    if (!notification.isRead) {
      list.replaceWhere(
        (n) => n.id == notification.id,
        notification.markedRead(),
      );
      if (unreadCount.value > 0) unreadCount.value--;
      unawaited(
        _repo.markRead(ids: [notification.id]).catchError((Object _) {}),
      );
    }
    final jobId = notification.jobId;
    final conversationId = notification.conversationId;
    if (jobId != null && jobId.isNotEmpty) {
      Get.toNamed(
        _session.isCustomer ? Routes.WORK_DETAILS : Routes.TECHNICIAN_EVIDENCE,
        arguments: {'jobId': jobId},
      );
    } else if (conversationId != null && conversationId.isNotEmpty) {
      Get.toNamed(
        Routes.CHAT_CONVERSATION,
        arguments: {'conversationId': conversationId},
      );
    }
  }
}
