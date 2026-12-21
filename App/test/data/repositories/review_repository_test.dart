import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late ReviewRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = ReviewRepository(h.api);
  });

  test('forTarget sends target and paging', () async {
    final fixture = h.reply('reviews_page') as Map;

    final page = await repo.forTarget('technician', 't1', page: 2);

    expectRequest(h.last,
        method: 'GET', path: '/reviews', query: {'targetType': 'technician', 'targetId': 't1', 'page': 2, 'limit': 10});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    expect(page.items.first.id, items.first['id']);
    expect(page.items.first.rating, items.first['rating']);
  });

  test('mine gets /reviews/me', () async {
    final fixture = h.reply('my_reviews_page') as Map;

    final page = await repo.mine();

    expectRequest(h.last, method: 'GET', path: '/reviews/me', query: {'page': 1, 'limit': 10});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    if (items.isNotEmpty) expect(page.items.first.id, items.first['id']);
  });

  test('myAppeals gets /reviews/appeals/me', () async {
    final fixture = h.reply('my_appeals_page') as Map;

    final page = await repo.myAppeals(page: 3);

    expectRequest(h.last, method: 'GET', path: '/reviews/appeals/me', query: {'page': 3, 'limit': 10});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    if (items.isNotEmpty) {
      expect(page.items.first.id, items.first['id']);
      expect(page.items.first.code, items.first['code']);
    }
  });

  test('create posts job, rating and text', () async {
    final fixture = h.reply('review') as Map;

    final review = await repo.create(jobId: 'j1', rating: 4, text: 'Good');

    expectRequest(h.last, method: 'POST', path: '/reviews', body: {'jobId': 'j1', 'rating': 4, 'text': 'Good'});
    expect(review.id, fixture['id']);
    expect(review.code, fixture['code']);
    expect(review.rating, fixture['rating']);
    expect(review.text, fixture['text']);
  });

  test('create omits empty text', () async {
    h.reply('review');

    await repo.create(jobId: 'j1', rating: 5, text: '');

    expectRequest(h.last, method: 'POST', path: '/reviews', body: {'jobId': 'j1', 'rating': 5});
  });

  test('appeal posts category and description', () async {
    final fixture = h.reply('appeal') as Map;

    final appeal = await repo.appeal('r1', category: 'offensive', description: 'Rude');

    expectRequest(h.last, method: 'POST', path: '/reviews/r1/appeal', body: {'category': 'offensive', 'description': 'Rude'});
    expect(appeal.id, fixture['id']);
    expect(appeal.code, fixture['code']);
    expect(appeal.category, fixture['category']);
    expect(appeal.status, fixture['status']);
  });

  test('appeal omits a null description', () async {
    h.reply('appeal');

    await repo.appeal('r1', category: 'spam');

    expectRequest(h.last, method: 'POST', path: '/reviews/r1/appeal', body: {'category': 'spam'});
  });
}
