import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/asset_model.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('AssetModel', () {
    test('asset fixture', () {
      final asset = AssetModel.fromJson(loadFixtureMap('asset'));
      expect(asset.id, '6b1d088757e4163d36abd1a3');
      expect(asset.name, 'Water tank');
      expect(asset.category!.id, '6b1ce60fc082ac8fe161fe58');
      expect(asset.category!.name, 'Certified plumbers');
      expect(asset.kind, 'annual_recurring');
      expect(asset.isDispatch, isFalse);
      expect(asset.kindLabel, 'Annual recurring');
      expect(asset.month, 6);
      expect(asset.day, 15);
      expect(asset.targetInspectionDate!.toUtc(), DateTime.parse('2027-06-15T00:00:00.000Z'));
      expect(asset.urgency, 'high');
      expect(asset.recurrenceTag, 'Annual recur');
      expect(asset.description, 'Annual inspection of the attic water tank');
      expect(asset.images, hasLength(1));
      expect(asset.images.single, contains('asset_image/6b1d088557e4163d36abd198/'));
      expect(asset.imageKeys, isEmpty);
      expect(asset.address, 'Grand-Place 1, Brussels');
      expect(asset.status, 'open');
      expect(asset.offersCount, 0);
      expect(asset.createdAt!.toUtc(), DateTime.parse('2026-12-12T08:40:39.302Z'));
    });

    test('assets_page', () {
      final page = Paginated.fromJson(loadFixtureMap('assets_page'), AssetModel.fromJson);
      expect(page.items, hasLength(1));
      expect(page.items.single.id, '6b1d088757e4163d36abd1a3');
      expect(page.total, 1);
      expect(page.hasMore, isFalse);
    });

    test('dispatch kind, defaults and null category/month/day', () {
      final asset = AssetModel.fromJson({'id': 'a', 'name': 'Leak', 'kind': 'dispatch'});
      expect(asset.isDispatch, isTrue);
      expect(asset.kindLabel, 'Dispatch');
      expect(asset.urgency, 'medium');
      expect(asset.status, 'open');
      expect(asset.category, isNull);
      expect(asset.month, isNull);
      expect(asset.day, isNull);
      expect(AssetModel.fromJson({'id': 'b'}).kind, 'annual_recurring');
    });
  });

  group('AssetDraft.toJson', () {
    test('full draft includes coordinates', () {
      const draft = AssetDraft(
        name: 'Water tank',
        kind: 'annual_recurring',
        urgency: 'high',
        categoryId: 'cat1',
        month: 6,
        day: 15,
        description: 'desc',
        imageKeys: ['k1', 'k2'],
        address: 'Grand-Place 1',
        latitude: 50.85,
        longitude: 4.35,
      );
      expect(draft.toJson(), {
        'name': 'Water tank',
        'kind': 'annual_recurring',
        'urgency': 'high',
        'categoryId': 'cat1',
        'month': 6,
        'day': 15,
        'description': 'desc',
        'imageKeys': ['k1', 'k2'],
        'address': 'Grand-Place 1',
        'latitude': 50.85,
        'longitude': 4.35,
      });
    });

    test('minimal draft: empty strings for description/address, no coordinates', () {
      const draft = AssetDraft(name: 'Leak', kind: 'dispatch', urgency: 'low', latitude: 50.0);
      final json = draft.toJson();
      expect(json, {
        'name': 'Leak',
        'kind': 'dispatch',
        'urgency': 'low',
        'categoryId': null,
        'month': null,
        'day': null,
        'description': '',
        'imageKeys': <String>[],
        'address': '',
      });
      expect(json.containsKey('latitude'), isFalse);
      expect(json.containsKey('longitude'), isFalse);
    });
  });

  test('asset_offers: provider, rating and nested quotation', () {
    final offers = (loadFixture('asset_offers') as List).map((item) => AssetOffer.fromJson(asMap(item))).toList();
    expect(offers, hasLength(1));
    final offer = offers.single;
    expect(offer.provider.id, '6b1d088657e4163d36abd199');
    expect(offer.provider.type, 'technician');
    expect(offer.provider.name, 'Tom Technician');
    expect(offer.providerRating, 0);
    expect(offer.createdAt!.toUtc(), DateTime.parse('2026-12-12T08:40:39.522Z'));
    expect(offer.quotation.id, '6b1d088757e4163d36abd1a9');
    expect(offer.quotation.total, 487.6);
    expect(offer.quotation.laborTotal, 260);
    expect(offer.quotation.assetId, '6b1d088757e4163d36abd1a3');
    expect(offer.quotation.isOpen, isTrue);
  });

  test('opportunities_page', () {
    final page = Paginated.fromJson(loadFixtureMap('opportunities_page'), OpportunityModel.fromJson);
    expect(page.items, hasLength(2));
    expect(page.total, 2);
    final first = page.items.first;
    expect(first.id, '6b1ce64a57e4163d36abd162');
    expect(first.kind, 'annual_recurring');
    expect(first.isDispatch, isFalse);
    expect(first.urgency, 'high');
    expect(first.title, 'Water tank mxk0s9n1');
    expect(first.category, 'Certified plumbers');
    expect(first.description, 'Annual inspection');
    expect(first.targetInspectionDate!.toUtc(), DateTime.parse('2028-06-15T00:00:00.000Z'));
    expect(first.distanceKm, 0.4);
    expect(first.customer.id, '6b1ce64a57e4163d36abd161');
    expect(first.customer.name, 'Claire Customer');
    expect(first.customer.isOnline, isFalse);
    expect(first.conversationId, isNull);
    expect(first.images, isEmpty);
    expect(first.createdAt!.toUtc(), DateTime.parse('2026-12-12T06:14:34.370Z'));
    final second = page.items.last;
    expect(second.id, '6b1d088757e4163d36abd1a3');
    expect(second.images, hasLength(1));
  });
}
