import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/repositories/artisan_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late ArtisanRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = ArtisanRepository(h.api);
  });

  test('list sends default paging and drops null filters', () async {
    final fixture = h.reply('artisans_page') as Map;

    final page = await repo.list();

    expectRequest(h.last, method: 'GET', path: '/artisans', query: {'page': 1, 'limit': 10});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    expect(page.items.first.id, items.first['id']);
    expect(page.items.first.name, items.first['name']);
    expect(page.page, fixture['meta']['page']);
    expect(page.total, fixture['meta']['total']);
    expect(page.totalPages, fixture['meta']['totalPages']);
  });

  test('list sends every filter', () async {
    h.reply('artisans_page');

    await repo.list(page: 2, limit: 5, categoryId: 'c1', type: 'technician', lat: 50.8, lng: 4.3);

    expectRequest(h.last,
        method: 'GET',
        path: '/artisans',
        query: {'page': 2, 'limit': 5, 'categoryId': 'c1', 'type': 'technician', 'lat': 50.8, 'lng': 4.3});
  });

  test('detail gets /artisans/:type/:id and parses it', () async {
    final fixture = h.reply('artisan_detail_technician') as Map;

    final detail = await repo.detail('technician', 'a1');

    expectRequest(h.last, method: 'GET', path: '/artisans/technician/a1');
    expect(detail.id, fixture['id']);
    expect(detail.type, fixture['type']);
    expect(detail.name, fixture['name']);
    expect(detail.email, fixture['email']);
    expect(detail.isVerified, fixture['isVerified']);
  });

  test('projects gets the projects page', () async {
    final fixture = h.reply('artisan_projects_page') as Map;

    final page = await repo.projects('company', 'co1', page: 3);

    expectRequest(h.last, method: 'GET', path: '/artisans/company/co1/projects', query: {'page': 3, 'limit': 10});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    if (items.isNotEmpty) {
      expect(page.items.first.id, items.first['id']);
      expect(page.items.first.title, items.first['title']);
    }
  });
}
