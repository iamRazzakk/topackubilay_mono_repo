import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/data/models/artisan_models.dart';
import 'package:topackubilay/data/models/common_models.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/models/review_models.dart';
import 'package:topackubilay/data/repositories/artisan_repository.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/features/artisan/controllers/artisan_details_controller.dart';
import 'package:topackubilay/features/artisan/controllers/artisan_list_controller.dart';
import 'package:topackubilay/features/artisan/controllers/old_project_details_controller.dart';
import 'package:topackubilay/features/artisan/views/artisan_details_view.dart';
import 'package:topackubilay/features/artisan/views/artisan_list_view.dart';
import 'package:topackubilay/features/artisan/views/old_project_details_view.dart';
import 'package:topackubilay/features/artisan/views/widgets/artisan_widgets.dart';

import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

List<ArtisanModel> longArtisans() => [
  for (final name in [longName, longWord])
    ArtisanModel(
      id: name,
      type: 'company',
      name: name,
      categories: [
        NamedRef(id: 'c', name: name == longName ? longText : longWord),
      ],
      rating: const RatingSummary(average: 4.85, count: 123456),
      priceFrom: 123456.78,
      isVerified: true,
      completedJobs: 98765,
      distanceKm: 12345.6,
    ),
];

ArtisanDetail longDetail(String type) => ArtisanDetail.fromJson({
  ...loadFixtureMap('artisan_detail_technician'),
  'type': type,
  'name': longName,
  'email': '$longWord@example.com',
  'phone': '+32 470 12 34 56 78 90 12 34 56 78 90 12 34',
  'bio': longText,
  'category': longText,
  'rating': {'average': 4.75, 'count': 123456},
  'priceFrom': 123456.78,
  'dispatchZoneKm': 12345,
  'distanceKm': 9999.9,
  'inQueue': 123456,
  'projectsCompleted': 987654,
  'services': [
    {'id': 's1', 'name': longText, 'price': 123456.78, 'level': 'regular'},
    {'id': 's2', 'name': longWord, 'price': 999999.99, 'level': 'emergency'},
  ],
});

ArtisanProject longProject({List<String> photos = const []}) =>
    ArtisanProject.fromJson({
      ...(loadFixtureMap('artisan_projects_page')['items'] as List).first
          as Map<String, dynamic>,
      'title': longText,
      'description': longText,
      'status': 'some_very_long_unknown_status_value_from_the_backend',
      'photos': photos,
      'rating': 4.5,
      'review': longText,
    });

ReviewModel longReview(String name) => ReviewModel.fromJson({
  ...(loadFixtureMap('reviews_page')['items'] as List).first
      as Map<String, dynamic>,
  'text': longText,
  'author': {'id': 'u', 'name': name},
});

void main() {
  setUpAll(registerFallbacks);

  late MockArtisanRepository artisans;
  late MockReviewRepository reviews;

  setUp(() {
    artisans = MockArtisanRepository();
    reviews = MockReviewRepository();
    Get.put<ArtisanRepository>(artisans);
    Get.put<ReviewRepository>(reviews);
    Get.put<ChatRepository>(MockChatRepository());
  });

  tearDown(() {
    Get.routing.args = null;
    Get.reset();
  });

  group('cards', () {
    overflowMatrix('RatingLabel / StarRow / VerifiedBadge with huge counts', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RatingLabel(average: 4.9, count: 1234567890, size: 14),
            StarRow(rating: 3.5, size: 18),
            VerifiedBadge(),
          ],
        ),
        size: size,
        locale: locale,
        wrapInScaffold: true,
      );
      expectNoOverflow(tester);
    });
  });

  group('screens', () {
    overflowMatrix(
      'ArtisanListView (long category title, filter chips, cards)',
      (tester, size, locale) async {
        Get.routing.args = {'categoryId': 'c', 'categoryName': longText};
        when(
          () => artisans.list(
            page: any(named: 'page'),
            categoryId: any(named: 'categoryId'),
            type: any(named: 'type'),
          ),
        ).thenAnswer((_) async => pageOf(longArtisans()));
        Get.put(ArtisanListController());
        await pumpForOverflow(
          tester,
          const ArtisanListView(),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester);
        expect(find.byType(ArtisanCard), findsWidgets);
      },
    );

    for (final type in ['technician', 'company']) {
      overflowMatrix(
        'ArtisanDetailsView $type (header, services, projects, reviews tabs)',
        (tester, size, locale) async {
          Get.routing.args = {'type': type, 'id': 'x'};
          when(
            () => artisans.detail(any(), any()),
          ).thenAnswer((_) async => longDetail(type));
          when(
            () => artisans.projects(any(), any(), page: any(named: 'page')),
          ).thenAnswer((_) async => pageOf([longProject(), longProject()]));
          when(
            () => reviews.forTarget(any(), any(), page: any(named: 'page')),
          ).thenAnswer(
            (_) async => pageOf([longReview(longName), longReview(longWord)]),
          );
          Get.put(ArtisanDetailsController());
          await pumpForOverflow(
            tester,
            const ArtisanDetailsView(),
            size: size,
            locale: locale,
          );
          expectNoOverflow(tester, reason: 'header + services');

          await tester.drag(
            find.byType(NestedScrollView),
            const Offset(0, -4000),
          );
          await tester.pump();
          expectNoOverflow(tester, reason: 'services scrolled');
          expect(find.byType(TabBar), findsOneWidget);

          for (final tab in [1, 2]) {
            await tester.tap(find.byType(Tab).at(tab));
            await tester.pump();
            await tester.pump(const Duration(milliseconds: 400));
            expectNoOverflow(tester, reason: 'tab $tab');
          }
        },
      );
    }

    overflowMatrix(
      'OldProjectDetailsView (long title, unknown status, review)',
      (tester, size, locale) async {
        Get.routing.args = {
          'project': longProject(
            photos: ['https://example.com/a.jpg', 'https://example.com/b.jpg'],
          ),
        };
        Get.put(OldProjectDetailsController());
        await pumpForOverflow(
          tester,
          const OldProjectDetailsView(),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester);
        await tester.drag(find.byType(ListView), const Offset(0, -3000));
        await tester.pump();
        expectNoOverflow(tester);
      },
    );
  });
}
