import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/models/asset_model.dart';
import 'package:topackubilay/data/repositories/asset_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late AssetRepository repo;
  const draft = AssetDraft(
    name: 'Water tank',
    kind: 'inspection',
    urgency: 'normal',
    categoryId: 'cat1',
    month: 6,
    day: 12,
    description: 'Check seals',
    imageKeys: ['asset_image/k1.png'],
    address: 'Rue 1, Brussels',
    latitude: 50.8,
    longitude: 4.3,
  );
  final draftJson = {
    'name': 'Water tank',
    'kind': 'inspection',
    'urgency': 'normal',
    'categoryId': 'cat1',
    'month': 6,
    'day': 12,
    'description': 'Check seals',
    'imageKeys': ['asset_image/k1.png'],
    'address': 'Rue 1, Brussels',
    'latitude': 50.8,
    'longitude': 4.3,
  };

  setUp(() {
    h = RepoHarness();
    repo = AssetRepository(h.api);
  });

  void expectAsset(AssetModel asset, Map fixture) {
    expect(asset.id, fixture['id']);
    expect(asset.name, fixture['name']);
    expect(asset.kind, fixture['kind']);
    expect(asset.urgency, fixture['urgency']);
  }

  test('list sends paging and drops null filters', () async {
    final fixture = h.reply('assets_page') as Map;

    final page = await repo.list();

    expectRequest(h.last, method: 'GET', path: '/assets', query: {'page': 1, 'limit': 10});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    expect(page.items.first.id, items.first['id']);
    expect(page.total, fixture['meta']['total']);
  });

  test('list sends status and kind', () async {
    h.reply('assets_page');

    await repo.list(page: 2, status: 'OPEN', kind: 'repair');

    expectRequest(h.last, method: 'GET', path: '/assets', query: {'page': 2, 'limit': 10, 'status': 'OPEN', 'kind': 'repair'});
  });

  test('get fetches one asset', () async {
    final fixture = h.reply('asset') as Map;

    final asset = await repo.get('as1');

    expectRequest(h.last, method: 'GET', path: '/assets/as1');
    expectAsset(asset, fixture);
  });

  test('create posts the draft', () async {
    final fixture = h.reply('asset') as Map;

    final asset = await repo.create(draft);

    expectRequest(h.last, method: 'POST', path: '/assets', body: draftJson);
    expectAsset(asset, fixture);
  });

  test('update patches the draft', () async {
    final fixture = h.reply('asset') as Map;

    final asset = await repo.update('as1', draft);

    expectRequest(h.last, method: 'PATCH', path: '/assets/as1', body: draftJson);
    expectAsset(asset, fixture);
  });

  test('delete sends DELETE /assets/:id', () async {
    h.data = null;

    await repo.delete('as1');

    expectRequest(h.last, method: 'DELETE', path: '/assets/as1');
  });

  test('offers parses the offer list', () async {
    final fixture = h.reply('asset_offers') as List;

    final offers = await repo.offers('as1');

    expectRequest(h.last, method: 'GET', path: '/assets/as1/offers');
    expect(offers.length, fixture.length);
    expect(offers.first.quotation.id, fixture.first['quotation']['id']);
    expect(offers.first.provider.id, fixture.first['provider']['id']);
  });

  test('opportunities sends kind=all by default and parses the page', () async {
    final fixture = h.reply('opportunities_page') as Map;

    final page = await repo.opportunities();

    expectRequest(h.last, method: 'GET', path: '/opportunities', query: {'page': 1, 'limit': 10, 'kind': 'all'});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    expect(page.items.first.id, items.first['id']);
  });

  test('opportunities sends the given kind and page', () async {
    h.reply('opportunities_page');

    await repo.opportunities(page: 2, kind: 'repair');

    expectRequest(h.last, method: 'GET', path: '/opportunities', query: {'page': 2, 'limit': 10, 'kind': 'repair'});
  });
}
