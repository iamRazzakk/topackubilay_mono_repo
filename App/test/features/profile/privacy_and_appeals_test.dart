import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/utils/view_state.dart';
import 'package:topackubilay/data/models/content_models.dart';
import 'package:topackubilay/data/models/review_models.dart';
import 'package:topackubilay/data/repositories/catalog_repository.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/features/profile/controllers/appeal_status_controller.dart';
import 'package:topackubilay/features/profile/controllers/privacy_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';

void main() {
  setUp(() => Get.testMode = true);
  tearDown(Get.reset);

  group('PrivacyController', () {
    late MockCatalogRepository catalog;
    setUp(() {
      catalog = MockCatalogRepository();
      Get.put<CatalogRepository>(catalog);
    });

    test('loads the privacy content as plain text', () async {
      final content = SiteContent.fromJson(loadFixtureMap('site_content_privacy'));
      when(() => catalog.content('privacy')).thenAnswer((_) async => content);
      final c = Get.put(PrivacyController());
      await pumpEventQueue();
      verify(() => catalog.content('privacy')).called(1);
      expect(c.text.value, content.plainText);
      expect(c.updatedAt.value, content.updatedAt);
      expect(c.state.status.value, content.plainText.isEmpty ? ViewStatus.empty : ViewStatus.success);
    });

    test('HTML is stripped; empty content → empty state', () async {
      when(() => catalog.content('privacy')).thenAnswer((_) async => const SiteContent(content: '<p>Hello &amp; welcome</p>'));
      final c = Get.put(PrivacyController());
      await pumpEventQueue();
      expect(c.text.value, 'Hello & welcome');
      expect(c.state.isSuccess, isTrue);

      when(() => catalog.content('privacy')).thenAnswer((_) async => const SiteContent(content: '  '));
      await c.load(refresh: true);
      expect(c.state.isEmpty, isTrue);
    });

    test('error → error state with the message', () async {
      when(() => catalog.content('privacy')).thenThrow(const ApiException('Not found', statusCode: 404));
      final c = Get.put(PrivacyController());
      await pumpEventQueue();
      expect(c.state.isError, isTrue);
      expect(c.state.errorMessage.value, 'Not found');
    });
  });

  group('AppealStatusController', () {
    late MockReviewRepository reviews;
    setUp(() {
      reviews = MockReviewRepository();
      Get.put<ReviewRepository>(reviews);
    });

    test('loads my appeals page 1', () async {
      final page = pageFixture('my_appeals_page', AppealModel.fromJson);
      when(() => reviews.myAppeals(page: any(named: 'page'))).thenAnswer((_) async => page);
      final c = Get.put(AppealStatusController());
      await pumpEventQueue();
      verify(() => reviews.myAppeals(page: 1)).called(1);
      expect(c.appeals.items.map((a) => a.id), page.items.map((a) => a.id));
      expect(c.appeals.state.isSuccess, isTrue);
    });

    test('empty → empty state', () async {
      when(() => reviews.myAppeals(page: any(named: 'page'))).thenAnswer((_) async => pageOf<AppealModel>([]));
      final c = Get.put(AppealStatusController());
      await pumpEventQueue();
      expect(c.appeals.state.isEmpty, isTrue);
    });

    test('error → error state', () async {
      when(() => reviews.myAppeals(page: any(named: 'page'))).thenThrow(const ApiException('Nope', statusCode: 500));
      final c = Get.put(AppealStatusController());
      await pumpEventQueue();
      expect(c.appeals.state.isError, isTrue);
      expect(c.appeals.state.errorMessage.value, 'Nope');
    });
  });
}
