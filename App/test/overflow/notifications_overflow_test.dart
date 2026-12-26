import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/data/models/notification_model.dart';
import 'package:topackubilay/data/repositories/notification_repository.dart';
import 'package:topackubilay/features/notifications/controllers/notifications_controller.dart';
import 'package:topackubilay/features/notifications/views/notifications_view.dart';
import 'package:topackubilay/features/notifications/views/widgets/notification_tile.dart';

import '../features/home/lifecycle_support.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

List<NotificationModel> longNotifications() => [
  for (final (index, title) in [longText, longWord, longName].indexed)
    NotificationModel(
      id: 'n$index',
      type: 'job.completed',
      title: title,
      body: index == 1 ? longWord : longText,
      data: [
        {'jobId': 'j'},
        {'conversationId': 'c'},
        <String, dynamic>{},
      ][index],
      isRead: index == 2,
      createdAt: DateTime.now().subtract(Duration(days: 400 * index)),
    ),
];

void main() {
  setUpAll(registerFallbacks);

  group('cards', () {
    overflowMatrix('NotificationTile with long title / body', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        Builder(
          builder: (_) => Column(
            children: [
              for (final notification in longNotifications())
                NotificationTile(notification: notification, onTap: () {}),
            ],
          ),
        ),
        size: size,
        locale: locale,
        wrapInScaffold: true,
      );
      expectNoOverflow(tester);
    });
  });

  group('screens', () {
    late MockNotificationRepository repo;
    late StreamController<JsonMap> notificationNew;

    setUp(() {
      repo = MockNotificationRepository();
      final socket = withLifecycle(MockSocketService());
      notificationNew = StreamController<JsonMap>.broadcast();
      when(
        () => socket.onNotificationNew,
      ).thenAnswer((_) => notificationNew.stream);
      when(() => repo.list(page: any(named: 'page'))).thenAnswer(
        (_) async => NotificationsPage(
          page: pageOf(longNotifications()),
          unreadCount: 99999,
        ),
      );
      Get.put<NotificationRepository>(repo);
      Get.put<SocketService>(socket);
      Get.put<SessionService>(
        withLifecycle(
          fakeSession(user: userFromSession('auth_session_customer')),
        ),
      );
    });

    tearDown(() async {
      await notificationNew.close();
      Get.reset();
    });

    overflowMatrix('NotificationsView list', (tester, size, locale) async {
      Get.put(NotificationsController());
      await pumpForOverflow(
        tester,
        const NotificationsView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      expect(find.byType(NotificationTile), findsWidgets);
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
      await tester.pump();
      expectNoOverflow(tester);
    });

    overflowMatrix('NotificationsView empty', (tester, size, locale) async {
      when(() => repo.list(page: any(named: 'page'))).thenAnswer(
        (_) async => NotificationsPage(
          page: pageOf(<NotificationModel>[]),
          unreadCount: 0,
        ),
      );
      Get.put(NotificationsController());
      await pumpForOverflow(
        tester,
        const NotificationsView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
    });
  });
}
