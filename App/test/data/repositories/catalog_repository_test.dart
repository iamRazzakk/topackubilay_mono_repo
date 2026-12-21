import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/repositories/catalog_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late CatalogRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = CatalogRepository(h.api);
  });

  test('categories parses the list', () async {
    final fixture = h.reply('service_categories') as List;

    final categories = await repo.categories();

    expectRequest(h.last, method: 'GET', path: '/service-categories');
    expect(categories.length, fixture.length);
    expect(categories.map((c) => c.id), fixture.map((c) => c['id']));
    expect(categories.first.name, fixture.first['name']);
  });

  test('grants without region sends no query', () async {
    final fixture = h.reply('grants') as List;

    final grants = await repo.grants();

    expectRequest(h.last, method: 'GET', path: '/grants');
    expect(grants.length, fixture.length);
    expect(grants.first.id, fixture.first['id']);
    expect(grants.first.title, fixture.first['title']);
    expect(grants.first.amount, (fixture.first['amount'] as num).toDouble());
  });

  test('grants sends region as category', () async {
    h.reply('grants');

    await repo.grants(region: 'brussels');

    expectRequest(h.last, method: 'GET', path: '/grants', query: {'category': 'brussels'});
  });

  test('content is fetched without auth', () async {
    final fixture = h.reply('site_content_privacy') as Map;

    final content = await repo.content('privacy');

    expectRequest(h.last, method: 'GET', path: '/settings/content/privacy', skipAuth: true);
    expect(content.content, fixture['content']);
    expect(content.updatedAt, DateTime.parse(fixture['updatedAt'] as String).toLocal());
  });
}
