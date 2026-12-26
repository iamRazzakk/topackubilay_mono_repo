import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/data/models/review_models.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/features/customer_profile/controllers/customer_profile_controller.dart';
import 'package:topackubilay/features/customer_profile/views/customer_profile_view.dart';
import 'package:topackubilay/features/customer_profile/views/widgets/customer_review_tile.dart';

import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

ReviewModel longReview(String name, {int rating = 4}) => ReviewModel.fromJson({
  ...(loadFixtureMap('reviews_page')['items'] as List).first
      as Map<String, dynamic>,
  'rating': rating,
  'text': longText,
  'author': {'id': 'u', 'name': name, 'profession': longText},
});

void main() {
  setUpAll(registerFallbacks);

  late MockReviewRepository reviews;

  setUp(() {
    reviews = MockReviewRepository();
    Get.put<ReviewRepository>(reviews);
    Get.put<ChatRepository>(MockChatRepository());
    Get.routing.args = {'customerId': 'c1', 'name': longName, 'assetId': 'a1'};
  });

  tearDown(() {
    Get.routing.args = null;
    Get.reset();
  });

  overflowMatrix('CustomerReviewTile (long author, profession, text)', (
    tester,
    size,
    locale,
  ) async {
    await pumpForOverflow(
      tester,
      Column(
        children: [
          CustomerReviewTile(review: longReview(longName)),
          CustomerReviewTile(review: longReview(longWord, rating: 3)),
        ],
      ),
      size: size,
      locale: locale,
      wrapInScaffold: true,
    );
    expectNoOverflow(tester);
  });

  for (final withReviews in [true, false]) {
    overflowMatrix(
      'CustomerProfileView ${withReviews ? 'with reviews' : 'no ratings yet'}',
      (tester, size, locale) async {
        when(
          () => reviews.forTarget(any(), any(), page: any(named: 'page')),
        ).thenAnswer(
          (_) async => pageOf(
            withReviews
                ? [longReview(longName), longReview(longWord, rating: 5)]
                : <ReviewModel>[],
          ),
        );
        Get.put(CustomerProfileController());
        await pumpForOverflow(
          tester,
          const CustomerProfileView(),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester);
        if (withReviews) {
          expect(find.byType(CustomerReviewTile), findsWidgets);
          await tester.drag(
            find.byType(Scrollable).last,
            const Offset(0, -2000),
          );
          await tester.pump();
          expectNoOverflow(tester);
        }
      },
    );
  }
}
