import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/models/technician_profile_model.dart';
import 'package:topackubilay/data/models/user_model.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('technician_me: user and profile', () {
    final me = TechnicianMe.fromJson(loadFixtureMap('technician_me'));
    expect(me.user.id, '6b1d088657e4163d36abd199');
    expect(me.user.role, UserRole.technician);
    expect(me.user.status, UserStatus.active);
    expect(me.user.isPendingTechnician, isFalse);

    final profile = me.profile;
    expect(profile.vatNumber, 'BE 0123.456.789');
    expect(profile.cbeDocumentName, isNull);
    expect(profile.verificationStatus, 'active');
    expect(profile.categories.single.id, '6b1ce60fc082ac8fe161fe58');
    expect(profile.categories.single.name, 'Certified plumbers');
    expect(profile.services, hasLength(2));
    expect(profile.services.first.id, '6b1d088657e4163d36abd19c');
    expect(profile.services.first.categoryId, '6b1ce60fc082ac8fe161fe58');
    expect(profile.services.first.price, 65);
    expect(profile.services.first.isEmergency, isFalse);
    expect(profile.services.last.price, 165);
    expect(profile.services.last.isEmergency, isTrue);
    expect(profile.openHour, '08:00');
    expect(profile.closeHour, '18:00');
    expect(profile.dispatchZoneKm, 30);
    expect(profile.routeOpportunitiesEnabled, isTrue);
    expect(profile.latitude, 50.8503);
    expect(profile.longitude, 4.3517);
    expect(profile.payoutsEnabled, isFalse);
    expect(profile.rating.average, 0);
    expect(profile.completedJobs, 0);
    expect(profile.rejectionReason, isNull);
  });

  test('cbeDocument as map or string; defaults', () {
    expect(TechnicianProfile.fromJson({'cbeDocument': {'name': 'cbe.pdf'}}).cbeDocumentName, 'cbe.pdf');
    expect(TechnicianProfile.fromJson({'cbeDocument': 'doc.pdf'}).cbeDocumentName, 'doc.pdf');
    final defaults = TechnicianProfile.fromJson({});
    expect(defaults.verificationStatus, 'pending');
    expect(defaults.openHour, '08:00');
    expect(defaults.closeHour, '18:00');
    expect(defaults.dispatchZoneKm, 30);
    expect(defaults.routeOpportunitiesEnabled, isTrue);
    expect(defaults.latitude, isNull);
    expect(defaults.services, isEmpty);
  });

  test('TechnicianService default level', () {
    final service = TechnicianService.fromJson({'id': 's', 'name': 'N', 'price': '12.5'});
    expect(service.level, 'regular');
    expect(service.price, 12.5);
    expect(service.isEmergency, isFalse);
  });
}
