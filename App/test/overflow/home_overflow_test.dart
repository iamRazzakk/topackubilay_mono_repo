import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/core/l10n/l10n.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/data/models/artisan_models.dart';
import 'package:topackubilay/data/models/common_models.dart';
import 'package:topackubilay/data/models/notification_model.dart';
import 'package:topackubilay/data/models/service_category_model.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/artisan_repository.dart';
import 'package:topackubilay/data/repositories/catalog_repository.dart';
import 'package:topackubilay/data/repositories/notification_repository.dart';
import 'package:topackubilay/features/artisan/views/widgets/artisan_widgets.dart';
import 'package:topackubilay/features/home/controllers/home_controller.dart';
import 'package:topackubilay/features/home/views/categories_view.dart';
import 'package:topackubilay/features/home/views/home_view.dart';
import 'package:topackubilay/features/home/views/widgets/category_tile.dart';

import '../features/home/lifecycle_support.dart';
import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

/// Long artisans: long names (with and without spaces), long category,
/// big counts, price and distance, so every row of the card is full.
List<ArtisanModel> longArtisans() => [
  ArtisanModel(
    id: 'a1',
    type: 'technician',
    name: longName,
    categories: [NamedRef(id: 'c', name: longText)],
    rating: const RatingSummary(average: 4.85, count: 123456),
    priceFrom: 123456.78,
    isVerified: true,
    completedJobs: 98765,
    distanceKm: 12345.6,
  ),
  ArtisanModel(
    id: 'a2',
    type: 'company',
    name: longWord,
    categories: [NamedRef(id: 'c', name: longWord)],
    rating: const RatingSummary(average: 5, count: 99999),
    priceFrom: 99999,
    isVerified: true,
    completedJobs: 12345,
    distanceKm: 999.9,
  ),
];

List<ServiceCategoryModel> longCategories() => [
  for (var i = 0; i < 6; i++)
    ServiceCategoryModel(
      id: 'c$i',
      name: i.isEven ? longText : longWord,
      startingRate: 123456.78,
    ),
];

void main() {
  setUpAll(registerFallbacks);

  group('cards', () {
    overflowMatrix('ArtisanCard with long data and the home "inquire" label', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        Builder(
          builder: (_) => Column(
            children: [
              for (final artisan in longArtisans()) ...[
                ArtisanCard(
                  artisan: artisan,
                  onTap: () {},
                  onChat: () {},
                  chatLabel: l10n.homeInquireQuote,
                ),
                ArtisanCard(artisan: artisan, onTap: () {}, onChat: () {}),
                ArtisanCard(
                  artisan: artisan,
                  onTap: () {},
                  onChat: () {},
                  isChatLoading: true,
                ),
                ArtisanCard(artisan: artisan, onTap: () {}),
              ],
            ],
          ),
        ),
        size: size,
        locale: locale,
        wrapInScaffold: true,
      );
      expectNoOverflow(tester);
    });

    overflowMatrix('CategoryTile in the 3-column home grid', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        Builder(
          builder: (_) => SizedBox(
            width: (size.width - 32 - 20) / 3,
            height: 128 * size.height / 812,
            child: CategoryTile(category: longCategories().first, onTap: () {}),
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
    late StreamController<JsonMap> notificationStream;

    setUp(() {
      final catalog = MockCatalogRepository();
      final artisans = MockArtisanRepository();
      final notifications = MockNotificationRepository();
      final socket = MockSocketService();
      notificationStream = StreamController<JsonMap>.broadcast();
      final user = UserModel.fromJson({
        ...loadFixtureMap('profile_user'),
        'firstName': longWord,
        'lastName': longName,
      });
      when(
        () => socket.onNotificationNew,
      ).thenAnswer((_) => notificationStream.stream);
      when(
        () => catalog.categories(),
      ).thenAnswer((_) async => longCategories());
      when(
        () => artisans.list(limit: 5),
      ).thenAnswer((_) async => pageOf(longArtisans()));
      when(() => notifications.list()).thenAnswer(
        (_) async => NotificationsPage.fromJson({
          ...loadFixtureMap('notifications_page'),
          'unreadCount': 1234,
        }),
      );
      Get.put<SessionService>(withLifecycle(fakeSession(user: user)));
      Get.put<CatalogRepository>(catalog);
      Get.put<ArtisanRepository>(artisans);
      Get.put<NotificationRepository>(notifications);
      Get.put<SocketService>(withLifecycle(socket));
      Get.put(HomeController());
    });

    tearDown(() async {
      await notificationStream.close();
      Get.reset();
    });

    overflowMatrix('HomeView (recommended artisans, categories, SOS card)', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        const HomeView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      // Scroll to the recommended artisans at the bottom.
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
      await tester.pump();
      expectNoOverflow(tester);
      expect(find.byType(ArtisanCard), findsWidgets);
    });

    overflowMatrix('CategoriesView', (tester, size, locale) async {
      await pumpForOverflow(
        tester,
        const CategoriesView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
    });
  });
}
