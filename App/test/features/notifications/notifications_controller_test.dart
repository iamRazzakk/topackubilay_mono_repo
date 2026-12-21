import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/core/utils/view_state.dart';
import 'package:topackubilay/data/models/notification_model.dart';
import 'package:topackubilay/data/repositories/notification_repository.dart';
import 'package:topackubilay/features/notifications/controllers/notifications_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

const _jobId = '6b1d088757e4163d36abd1ac';
const _conversationId = '6b1d088757e4163d36abd1a4';

/// Lets GetX start a mocked [GetxService].
T _service<T extends GetLifeCycleBase>(T mock) {
  when(() => mock.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
  return mock;
}

NotificationsPage _fixture() => NotificationsPage.fromJson(loadFixtureMap('notifications_page'));

NotificationModel _notification(String id, {bool isRead = false, Map<String, dynamic> data = const {}}) =>
    NotificationModel(id: id, type: 'test', title: 'Title $id', data: data, isRead: isRead);

void main() {
  late MockNotificationRepository repo;
  late MockSocketService socket;
  late StreamController<JsonMap> notificationNew;

  setUpAll(registerFallbacks);

  setUp(() {
    Get.testMode = true;
    repo = MockNotificationRepository();
    socket = _service(MockSocketService());
    notificationNew = StreamController<JsonMap>.broadcast();
    when(() => socket.onNotificationNew).thenAnswer((_) => notificationNew.stream);
    when(() => repo.list(page: any(named: 'page'))).thenAnswer((_) async => _fixture());
    when(() => repo.markRead(ids: any(named: 'ids'))).thenAnswer((_) async {});
    when(() => repo.delete(any())).thenAnswer((_) async {});
    Get.put<NotificationRepository>(repo);
    Get.put<SocketService>(socket);
  });

  tearDown(() async {
    await notificationNew.close();
    Get.reset();
  });

  void useSession(String fixture) => Get.put<SessionService>(_service(fakeSession(user: userFromSession(fixture))));

  Future<NotificationsController> create() async {
    final controller = Get.put(NotificationsController());
    await pumpEventQueue();
    return controller;
  }

  group('load', () {
    setUp(() => useSession('auth_session_customer'));

    test('loads page 1 and the unread total', () async {
      final controller = await create();

      expect(controller.list.state.status.value, ViewStatus.success);
      expect(controller.list.items, hasLength(7));
      expect(controller.unreadCount.value, 7);
      expect(controller.list.total.value, 7);
      verify(() => repo.list(page: 1)).called(1);
    });

    test('empty → empty state, unread 0', () async {
      when(() => repo.list(page: any(named: 'page')))
          .thenAnswer((_) async => NotificationsPage(page: pageOf(<NotificationModel>[]), unreadCount: 0));

      final controller = await create();

      expect(controller.list.state.status.value, ViewStatus.empty);
      expect(controller.unreadCount.value, 0);
    });

    test('ApiException → error state with the message', () async {
      when(() => repo.list(page: any(named: 'page'))).thenThrow(const ApiException('Unauthorized', statusCode: 401));

      final controller = await create();

      expect(controller.list.state.status.value, ViewStatus.error);
      expect(controller.list.state.errorMessage.value, 'Unauthorized');
    });
  });

  group('socket notification:new', () {
    setUp(() => useSession('auth_session_customer'));

    test('prepends new notifications and bumps unread; ignores duplicates and empty ids', () async {
      final controller = await create();

      notificationNew.add({
        'notification': {'id': 'n-live', 'type': 'job.updated', 'title': 'Live', 'isRead': false},
      });
      await pumpEventQueue();
      expect(controller.list.items.first.id, 'n-live');
      expect(controller.unreadCount.value, 8);
      expect(controller.list.total.value, 8);

      // Duplicate.
      notificationNew.add({
        'notification': {'id': 'n-live', 'title': 'Live'},
      });
      // No id.
      notificationNew.add({
        'notification': {'title': 'No id'},
      });
      await pumpEventQueue();
      expect(controller.list.items, hasLength(8));
      expect(controller.unreadCount.value, 8);

      // Bare payload (no `notification` key), already read.
      notificationNew.add({'id': 'n-bare', 'title': 'Bare', 'isRead': true});
      await pumpEventQueue();
      expect(controller.list.items.first.id, 'n-bare');
      expect(controller.unreadCount.value, 8);
    });

    test('a live notification turns an empty list into success', () async {
      when(() => repo.list(page: any(named: 'page')))
          .thenAnswer((_) async => NotificationsPage(page: pageOf(<NotificationModel>[]), unreadCount: 0));
      final controller = await create();

      notificationNew.add({
        'notification': {'id': 'n1', 'title': 'Hi'},
      });
      await pumpEventQueue();

      expect(controller.list.state.status.value, ViewStatus.success);
      expect(controller.unreadCount.value, 1);
    });
  });

  group('mark all read', () {
    setUp(() => useSession('auth_session_customer'));

    test('calls markRead without ids and marks every item read', () async {
      final controller = await create();

      await controller.markAllRead();

      verify(() => repo.markRead()).called(1);
      expect(controller.list.items.every((n) => n.isRead), isTrue);
      expect(controller.unreadCount.value, 0);
      expect(controller.isMarkingAll.value, isFalse);
    });

    testWidgets('error → snackbar, items unchanged', (tester) async {
      when(() => repo.markRead(ids: any(named: 'ids'))).thenThrow(const ApiException('Try later'));
      await pumpRouterHarness(tester, initialRoute: Routes.NOTIFICATIONS);
      final controller = Get.put(NotificationsController());
      await tester.pump();

      await controller.markAllRead();
      await tester.pump();

      expect(find.text('Try later'), findsOneWidget);
      expect(controller.list.items.any((n) => n.isRead), isFalse);
      expect(controller.unreadCount.value, 7);
      expect(controller.isMarkingAll.value, isFalse);
      await settleSnackbars(tester);
    });
  });

  group('delete', () {
    setUp(() => useSession('auth_session_customer'));

    test('removes optimistically and calls the repository', () async {
      final controller = await create();
      final target = controller.list.items[2];

      await controller.delete(target);

      verify(() => repo.delete(target.id)).called(1);
      expect(controller.list.items.any((n) => n.id == target.id), isFalse);
      expect(controller.list.items, hasLength(6));
      expect(controller.list.total.value, 6);
      expect(controller.unreadCount.value, 6);
    });

    test('deleting the last item → empty state', () async {
      when(() => repo.list(page: any(named: 'page')))
          .thenAnswer((_) async => NotificationsPage(page: pageOf([_notification('only', isRead: true)]), unreadCount: 0));
      final controller = await create();

      await controller.delete(controller.list.items.single);

      expect(controller.list.state.status.value, ViewStatus.empty);
      expect(controller.unreadCount.value, 0);
    });

    test('unknown notification → nothing', () async {
      final controller = await create();

      await controller.delete(_notification('missing'));

      verifyNever(() => repo.delete(any()));
      expect(controller.list.items, hasLength(7));
    });

    testWidgets('error → restored at the same position, counts restored, snackbar', (tester) async {
      when(() => repo.delete(any())).thenThrow(const ApiException('Cannot delete'));
      await pumpRouterHarness(tester, initialRoute: Routes.NOTIFICATIONS);
      final controller = Get.put(NotificationsController());
      await tester.pump();
      final ids = controller.list.items.map((n) => n.id).toList();
      final target = controller.list.items[3];

      await controller.delete(target);
      await tester.pump();

      expect(controller.list.items.map((n) => n.id).toList(), ids);
      expect(controller.list.total.value, 7);
      expect(controller.unreadCount.value, 7);
      expect(controller.list.state.status.value, ViewStatus.success);
      expect(find.text('Cannot delete'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('error on the only item → restored and back to success', (tester) async {
      when(() => repo.list(page: any(named: 'page')))
          .thenAnswer((_) async => NotificationsPage(page: pageOf([_notification('only')]), unreadCount: 1));
      when(() => repo.delete(any())).thenThrow(const ApiException('Cannot delete'));
      await pumpRouterHarness(tester, initialRoute: Routes.NOTIFICATIONS);
      final controller = Get.put(NotificationsController());
      await tester.pump();

      await controller.delete(controller.list.items.single);
      await tester.pump();

      expect(controller.list.items.single.id, 'only');
      expect(controller.unreadCount.value, 1);
      expect(controller.list.state.status.value, ViewStatus.success);
      await settleSnackbars(tester);
    });
  });

  group('open (tap)', () {
    Future<NotificationsController> start(WidgetTester tester, String session) async {
      useSession(session);
      await pumpRouterHarness(tester, initialRoute: Routes.NOTIFICATIONS);
      final controller = Get.put(NotificationsController());
      await tester.pump();
      return controller;
    }

    testWidgets('customer + job → WORK_DETAILS; marks it read', (tester) async {
      final controller = await start(tester, 'auth_session_customer');
      final target = controller.list.items.first;
      expect(target.jobId, _jobId);

      await controller.open(target);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.WORK_DETAILS);
      expect(Get.arguments, {'jobId': _jobId});
      verify(() => repo.markRead(ids: [target.id])).called(1);
      expect(controller.list.items.first.isRead, isTrue);
      expect(controller.unreadCount.value, 6);
    });

    testWidgets('technician + job → TECHNICIAN_EVIDENCE', (tester) async {
      final controller = await start(tester, 'auth_session_technician_pending');

      await controller.open(controller.list.items.first);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.TECHNICIAN_EVIDENCE);
      expect(Get.arguments, {'jobId': _jobId});
    });

    testWidgets('employee + job → TECHNICIAN_EVIDENCE', (tester) async {
      final controller = await start(tester, 'auth_session_employee');

      await controller.open(controller.list.items.first);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.TECHNICIAN_EVIDENCE);
    });

    testWidgets('conversation → CHAT_CONVERSATION', (tester) async {
      final controller = await start(tester, 'auth_session_customer');
      final target = controller.list.items.firstWhere((n) => n.jobId == null);
      expect(target.conversationId, _conversationId);

      await controller.open(target);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
      expect(Get.arguments, {'conversationId': _conversationId});
    });

    testWidgets('already read, no target → no request, no navigation', (tester) async {
      final controller = await start(tester, 'auth_session_customer');
      clearInteractions(repo);

      await controller.open(_notification('plain', isRead: true));
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.NOTIFICATIONS);
      verifyNever(() => repo.markRead(ids: any(named: 'ids')));
      expect(controller.unreadCount.value, 7);
    });

    testWidgets('markRead failure is swallowed', (tester) async {
      when(() => repo.markRead(ids: any(named: 'ids'))).thenAnswer((_) async => throw const ApiException('fail'));
      final controller = await start(tester, 'auth_session_customer');

      await controller.open(controller.list.items.first);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.WORK_DETAILS);
    });
  });
}
