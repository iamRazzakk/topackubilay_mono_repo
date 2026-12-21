import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/data/models/artisan_models.dart';
import 'package:topackubilay/data/models/notification_model.dart';
import 'package:topackubilay/data/models/service_category_model.dart';
import 'package:topackubilay/data/repositories/artisan_repository.dart';
import 'package:topackubilay/data/repositories/catalog_repository.dart';
import 'package:topackubilay/data/repositories/notification_repository.dart';
import 'package:topackubilay/features/home/controllers/home_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import 'lifecycle_support.dart';

void main() {
  late MockCatalogRepository catalog;
  late MockArtisanRepository artisans;
  late MockNotificationRepository notifications;
  late MockSocketService socket;
  late StreamController<JsonMap> notificationStream;

  final user = userFromSession('auth_session_customer');
  final categoryFixture = (loadFixture('service_categories') as List).cast<Map<String, dynamic>>();
  final activeCategories = categoryFixture.map(ServiceCategoryModel.fromJson).toList();
  const inactive = ServiceCategoryModel(id: 'off', name: 'Hidden', isActive: false);
  final artisanPage = pageFixture('artisans_page', ArtisanModel.fromJson);
  final notificationsPage = NotificationsPage.fromJson(loadFixtureMap('notifications_page'));

  setUp(() {
    Get.testMode = true;
    catalog = MockCatalogRepository();
    artisans = MockArtisanRepository();
    notifications = MockNotificationRepository();
    socket = MockSocketService();
    notificationStream = StreamController<JsonMap>.broadcast();
    when(() => socket.onNotificationNew).thenAnswer((_) => notificationStream.stream);
    when(() => catalog.categories()).thenAnswer((_) async => [...activeCategories, inactive]);
    when(() => artisans.list(limit: 5)).thenAnswer((_) async => artisanPage);
    when(() => notifications.list()).thenAnswer((_) async => notificationsPage);
    Get.put<SessionService>(withLifecycle(fakeSession(user: user)));
    Get.put<CatalogRepository>(catalog);
    Get.put<ArtisanRepository>(artisans);
    Get.put<NotificationRepository>(notifications);
    Get.put<SocketService>(withLifecycle(socket));
  });

  tearDown(() async {
    await notificationStream.close();
    Get.reset();
  });

  HomeController create() => Get.put(HomeController());

  group('load', () {
    test('success: active categories, 5 recommended artisans and the unread badge', () async {
      final controller = create();
      expect(controller.state.isLoading, isTrue);
      await pumpEventQueue();

      expect(controller.state.isSuccess, isTrue);
      expect(controller.categories.length, activeCategories.length);
      expect(controller.categories.any((c) => c.id == 'off'), isFalse);
      expect(controller.recommended.length, artisanPage.items.length);
      expect(controller.unreadNotifications.value, notificationsPage.unreadCount);
      verify(() => artisans.list(limit: 5)).called(1);
      expect(controller.firstName, user.firstName);
      expect(controller.avatar, user.avatar);
    });

    test('empty: no categories and no artisans', () async {
      when(() => catalog.categories()).thenAnswer((_) async => [inactive]);
      when(() => artisans.list(limit: 5)).thenAnswer((_) async => pageOf(<ArtisanModel>[]));
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isEmpty, isTrue);
    });

    test('error: ApiException message is shown', () async {
      when(() => catalog.categories()).thenThrow(const ApiException('Server down', statusCode: 500));
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isError, isTrue);
      expect(controller.state.errorMessage.value, 'Server down');
    });

    test('artisan failure also fails the page', () async {
      when(() => artisans.list(limit: 5)).thenAnswer((_) async => throw const ApiException('No artisans', isNetwork: true));
      final controller = create();
      await pumpEventQueue();

      expect(controller.state.isError, isTrue);
      expect(controller.state.errorMessage.value, 'No artisans');
      expect(controller.state.isNetworkError.value, isTrue);
    });

    test('pull to refresh is silent and reloads the unread badge', () async {
      final controller = create();
      await pumpEventQueue();
      final statuses = <Object>[];
      controller.state.status.listen(statuses.add);

      await controller.load(refresh: true);
      await pumpEventQueue();

      expect(statuses.where((s) => s.toString().contains('loading')), isEmpty);
      expect(controller.state.isSuccess, isTrue);
      verify(() => notifications.list()).called(2);
      verify(() => catalog.categories()).called(2);
    });
  });

  group('unread badge', () {
    test('a failing notifications call keeps 0 and does not fail the page', () async {
      when(() => notifications.list()).thenThrow(const ApiException('nope'));
      final controller = create();
      await pumpEventQueue();

      expect(controller.unreadNotifications.value, 0);
      expect(controller.state.isSuccess, isTrue);
    });

    test('socket notification.new increments the badge', () async {
      final controller = create();
      await pumpEventQueue();
      final before = controller.unreadNotifications.value;

      notificationStream.add({'id': 'n1'});
      notificationStream.add({'id': 'n2'});
      await pumpEventQueue();

      expect(controller.unreadNotifications.value, before + 2);
    });

    test('closing the controller stops listening', () async {
      final controller = create();
      await pumpEventQueue();
      final before = controller.unreadNotifications.value;
      Get.delete<HomeController>();

      notificationStream.add({'id': 'n1'});
      await pumpEventQueue();

      expect(controller.unreadNotifications.value, before);
    });
  });

  test('filteredCategories matches the search box (case-insensitive, trimmed)', () async {
    final controller = create();
    await pumpEventQueue();

    expect(controller.filteredCategories.length, activeCategories.length);
    controller.categoryQuery.value = '  ELECTR ';
    expect(controller.filteredCategories.map((c) => c.name), ['Electricians']);
    controller.categoryQuery.value = 'zzz';
    expect(controller.filteredCategories, isEmpty);
  });

  group('navigation', () {
    testWidgets('openDispatch → ASSET_FORM with kind dispatch', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final controller = create();
      controller.openDispatch();
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.ASSET_FORM);
      expect(Get.arguments, {'kind': 'dispatch'});
    });

    testWidgets('openCategory → ARTISANS with the category', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final controller = create();
      controller.openCategory(activeCategories.first);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.ARTISANS);
      expect(Get.arguments, {'categoryId': activeCategories.first.id, 'categoryName': activeCategories.first.name});
    });

    testWidgets('openArtisans → ARTISANS without arguments', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      create().openArtisans();
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.ARTISANS);
      expect(Get.arguments, isNull);
    });

    testWidgets('openArtisan → ARTISAN_DETAILS with type and id', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final company = artisanPage.items.last;
      create().openArtisan(company);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.ARTISAN_DETAILS);
      expect(Get.arguments, {'type': 'company', 'id': company.id});
    });

    testWidgets('openAllCategories clears the query and opens CATEGORIES', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final controller = create();
      controller.categoryQuery.value = 'plumb';
      controller.openAllCategories();
      await pumpTransitions(tester);

      expect(controller.categoryQuery.value, '');
      expect(Get.currentRoute, Routes.CATEGORIES);
    });

    testWidgets('openNotifications → NOTIFICATIONS, reloads the badge on return', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final controller = create();
      await tester.pump();
      clearInteractions(notifications);
      when(() => notifications.list())
          .thenAnswer((_) async => NotificationsPage(page: notificationsPage.page, unreadCount: 0));

      final future = controller.openNotifications();
      await pumpTransitions(tester);
      expect(Get.currentRoute, Routes.NOTIFICATIONS);

      Get.back();
      await pumpTransitions(tester);
      await future;
      await tester.pump();

      expect(Get.currentRoute, Routes.MAIN);
      verify(() => notifications.list()).called(1);
      expect(controller.unreadNotifications.value, 0);
    });
  });
}
