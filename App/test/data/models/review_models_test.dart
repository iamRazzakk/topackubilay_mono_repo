import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/review_models.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('ReviewModel', () {
    test('review fixture (no appeal)', () {
      final review = ReviewModel.fromJson(loadFixtureMap('review'));
      expect(review.id, '6b1d088957e4163d36abd1bc');
      expect(review.code, 'RV-00003');
      expect(review.rating, 5);
      expect(review.text, 'Fast and professional');
      expect(review.author.id, '6b1d088557e4163d36abd198');
      expect(review.author.name, 'Claire Customer');
      expect(review.createdAt!.toUtc(), DateTime.parse('2026-12-12T08:40:41.250Z'));
      expect(review.status, isNull);
      expect(review.appeal, isNull);
      expect(review.canAppeal, isTrue);
    });

    test('reviews_page', () {
      final page = Paginated.fromJson(loadFixtureMap('reviews_page'), ReviewModel.fromJson);
      expect(page.items, hasLength(1));
      expect(page.items.single.code, 'RV-00003');
      expect(page.total, 1);
    });

    test('my_reviews_page: status and appeal ref', () {
      final page = Paginated.fromJson(loadFixtureMap('my_reviews_page'), ReviewModel.fromJson);
      final review = page.items.single;
      expect(review.id, '6b1d088957e4163d36abd1bf');
      expect(review.code, 'RV-00004');
      expect(review.rating, 3);
      expect(review.text, 'Slow to reply');
      expect(review.author.name, 'Tom Technician');
      expect(review.status, 'visible');
      expect(review.appeal!.id, '6b1d088957e4163d36abd1c1');
      expect(review.appeal!.code, 'APP-00002');
      expect(review.appeal!.status, 'open');
      expect(review.appeal!.category, 'false_review');
      expect(review.canAppeal, isFalse);
    });
  });

  group('AppealModel', () {
    test('appeal fixture', () {
      final appeal = AppealModel.fromJson(loadFixtureMap('appeal'));
      expect(appeal.id, '6b1d088957e4163d36abd1c1');
      expect(appeal.code, 'APP-00002');
      expect(appeal.category, 'false_review');
      expect(appeal.description, 'I replied within the hour');
      expect(appeal.status, 'open');
      expect(appeal.statusLabel, 'Under review');
      expect(appeal.reviewCode, 'RV-00004');
      expect(appeal.reviewRating, 3);
      expect(appeal.reviewText, 'Slow to reply');
      expect(appeal.createdAt!.toUtc(), DateTime.parse('2026-12-12T08:40:41.375Z'));
    });

    test('my_appeals_page', () {
      final page = Paginated.fromJson(loadFixtureMap('my_appeals_page'), AppealModel.fromJson);
      expect(page.items, hasLength(1));
      expect(page.items.single.code, 'APP-00002');
      expect(page.items.single.reviewRating, 3);
    });

    test('statusLabel for every status; missing review', () {
      AppealModel withStatus(String status) => AppealModel.fromJson({'id': 'a', 'code': 'c', 'category': 'x', 'status': status});
      expect(withStatus('review_removed').statusLabel, 'Review removed');
      expect(withStatus('dismissed').statusLabel, 'Dismissed');
      expect(withStatus('other').statusLabel, 'other');
      final bare = AppealModel.fromJson({'id': 'a'});
      expect(bare.status, 'open');
      expect(bare.reviewCode, isNull);
      expect(bare.reviewRating, isNull);
    });
  });
}
