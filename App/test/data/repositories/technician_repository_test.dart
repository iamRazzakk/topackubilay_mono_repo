import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/repositories/technician_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late TechnicianRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = TechnicianRepository(h.api);
    h.data = null;
  });

  test('me parses user and profile', () async {
    final fixture = h.reply('technician_me') as Map;

    final me = await repo.me();

    expectRequest(h.last, method: 'GET', path: '/technicians/me');
    expect(me.user.id, fixture['user']['id']);
    expect(me.user.email, fixture['user']['email']);
    final profile = fixture['profile'] as Map;
    if (profile['verificationStatus'] != null) expect(me.profile.verificationStatus, profile['verificationStatus']);
    if (profile['openHour'] != null) expect(me.profile.openHour, profile['openHour']);
  });

  test('updateOperations patches every given field', () async {
    await repo.updateOperations(
      openHour: '08:00',
      closeHour: '18:00',
      dispatchZoneKm: 25,
      routeOpportunitiesEnabled: true,
      latitude: 50.8,
      longitude: 4.3,
    );

    expectRequest(h.last, method: 'PATCH', path: '/technicians/me/operations', body: {
      'openHour': '08:00',
      'closeHour': '18:00',
      'dispatchZoneKm': 25.0,
      'routeOpportunitiesEnabled': true,
      'latitude': 50.8,
      'longitude': 4.3,
    });
  });

  test('updateOperations skips a half location', () async {
    await repo.updateOperations(openHour: '09:00', latitude: 50.8);

    expectRequest(h.last, method: 'PATCH', path: '/technicians/me/operations', body: {'openHour': '09:00'});
  });

  test('setCategories puts the ids', () async {
    await repo.setCategories(['c1', 'c2']);

    expectRequest(h.last, method: 'PUT', path: '/technicians/me/categories', body: {'categoryIds': ['c1', 'c2']});
  });

  test('addService posts name, price, level and category', () async {
    await repo.addService(name: 'Leak fix', price: 80, level: 'urgent', categoryId: 'c1');

    expectRequest(h.last,
        method: 'POST',
        path: '/technicians/me/services',
        body: {'name': 'Leak fix', 'price': 80.0, 'level': 'urgent', 'categoryId': 'c1'});
  });

  test('addService defaults level to regular and omits null category', () async {
    await repo.addService(name: 'Leak fix', price: 80);

    expectRequest(h.last, method: 'POST', path: '/technicians/me/services', body: {'name': 'Leak fix', 'price': 80.0, 'level': 'regular'});
  });

  test('updateService patches only given fields', () async {
    await repo.updateService('s1', price: 95);

    expectRequest(h.last, method: 'PATCH', path: '/technicians/me/services/s1', body: {'price': 95.0});
  });

  test('updateService patches all fields', () async {
    await repo.updateService('s1', name: 'N', price: 1, level: 'regular');

    expectRequest(h.last, method: 'PATCH', path: '/technicians/me/services/s1', body: {'name': 'N', 'price': 1.0, 'level': 'regular'});
  });

  test('removeService sends DELETE', () async {
    await repo.removeService('s1');

    expectRequest(h.last, method: 'DELETE', path: '/technicians/me/services/s1');
  });

  test('updateVerification patches the given fields', () async {
    await repo.updateVerification(vatNumber: 'BE0123', cbeDocumentKey: 'cbe_document/k.pdf', cbeDocumentName: 'cbe.pdf');

    expectRequest(h.last,
        method: 'PATCH',
        path: '/technicians/me/verification',
        body: {'vatNumber': 'BE0123', 'cbeDocumentKey': 'cbe_document/k.pdf', 'cbeDocumentName': 'cbe.pdf'});
  });

  test('updateVerification omits null fields', () async {
    await repo.updateVerification(vatNumber: 'BE0123');

    expectRequest(h.last, method: 'PATCH', path: '/technicians/me/verification', body: {'vatNumber': 'BE0123'});
  });
}
