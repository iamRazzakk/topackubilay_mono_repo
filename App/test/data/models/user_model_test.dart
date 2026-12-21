import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/models/user_model.dart';

import '../../helpers/fixtures.dart';

void main() {
  group('AuthSession', () {
    test('auth_session_customer', () {
      final session = AuthSession.fromJson(loadFixtureMap('auth_session_customer'));
      expect(session.token, 'test-access-token');
      expect(session.refreshToken, 'test-refresh-token');
      final user = session.user;
      expect(user.id, '6b1d088557e4163d36abd198');
      expect(user.name, 'Claire Customer');
      expect(user.email, 'fx.customer.mxk605wf@example.com');
      expect(user.role, UserRole.customer);
      expect(user.status, UserStatus.active);
      expect(user.isCustomer, isTrue);
      expect(user.isActive, isTrue);
      expect(user.isPendingTechnician, isFalse);
      expect(user.language, 'en');
      expect(user.rating.average, 0);
      expect(user.rating.count, 0);
      expect(user.biometricEnabled, isFalse);
      expect(user.mustChangePassword, isFalse);
      expect(user.createdAt!.toUtc(), DateTime.parse('2026-12-12T08:40:37.616Z'));
    });

    test('auth_session_employee', () {
      final user = AuthSession.fromJson(loadFixtureMap('auth_session_employee')).user;
      expect(user.id, '6b1d088b57e4163d36abd1cb');
      expect(user.role, UserRole.employee);
      expect(user.isEmployee, isTrue);
      expect(user.phone, '+32 470 00 00 01');
      expect(user.companyId, '6b1d088957e4163d36abd1c9');
      expect(user.skill, 'Electrician');
      expect(user.note, isNull, reason: 'empty string becomes null');
      expect(user.mustChangePassword, isTrue);
      expect(user.initials, 'JP');
      expect(user.firstName, 'Jan');
    });

    test('auth_session_technician_pending', () {
      final user = AuthSession.fromJson(loadFixtureMap('auth_session_technician_pending')).user;
      expect(user.role, UserRole.technician);
      expect(user.status, UserStatus.pending);
      expect(user.isTechnician, isTrue);
      expect(user.isActive, isFalse);
      expect(user.isPendingTechnician, isTrue);
    });
  });

  group('UserModel', () {
    test('profile_user fixture', () {
      final user = UserModel.fromJson(loadFixtureMap('profile_user'));
      expect(user.id, '6b1d088557e4163d36abd198');
      expect(user.phone, '+32 470 11 22 33');
      expect(user.address, 'Grand-Place 1, Brussels');
      expect(user.role, UserRole.customer);
      expect(user.initials, 'CC');
      expect(user.firstName, 'Claire');
    });

    test('toJson round trip keeps the raw JSON', () {
      final json = loadFixtureMap('profile_user');
      final user = UserModel.fromJson(json);
      expect(user.toJson(), json);
      final again = UserModel.fromJson(user.toJson());
      expect(again.id, user.id);
      expect(again.email, user.email);
      expect(again.role, user.role);
      expect(again.createdAt, user.createdAt);
    });

    test('toJson without raw builds the map and round trips', () {
      final user = UserModel(
        id: 'u1',
        name: 'Ann Admin',
        email: 'a@b.c',
        role: UserRole.companyAdmin,
        status: UserStatus.blocked,
        phone: '1',
        language: 'fr',
        rating: const RatingSummary(average: 4.5, count: 2),
        biometricEnabled: true,
        createdAt: DateTime.utc(2026, 1, 2, 3, 4, 5),
      );
      final json = user.toJson();
      expect(json['role'], 'company_admin');
      expect(json['status'], 'blocked');
      expect(json['rating'], {'average': 4.5, 'count': 2});
      expect(json['createdAt'], '2026-01-02T03:04:05.000Z');
      final back = UserModel.fromJson(json);
      expect(back.id, 'u1');
      expect(back.name, 'Ann Admin');
      expect(back.role, UserRole.companyAdmin);
      expect(back.status, UserStatus.blocked);
      expect(back.phone, '1');
      expect(back.language, 'fr');
      expect(back.rating.average, 4.5);
      expect(back.rating.count, 2);
      expect(back.biometricEnabled, isTrue);
      expect(back.createdAt!.toUtc(), DateTime.utc(2026, 1, 2, 3, 4, 5));
    });

    test('initials edge cases', () {
      UserModel named(String name) => UserModel(id: '1', name: name, email: '', role: UserRole.customer, status: UserStatus.active);
      expect(named('').initials, '?');
      expect(named('   ').initials, '?');
      expect(named('madonna').initials, 'M');
      expect(named('  jan  van  peeters ').initials, 'JP');
    });

    test('companyName falls back to company.name', () {
      final user = UserModel.fromJson({'id': '1', 'company': {'name': 'BELPRO'}});
      expect(user.companyName, 'BELPRO');
    });
  });

  group('enums', () {
    test('UserRole fromJson / apiValue / label', () {
      expect(UserRole.fromJson('company_admin'), UserRole.companyAdmin);
      expect(UserRole.fromJson('admin'), UserRole.admin);
      expect(UserRole.fromJson('unknown'), UserRole.customer);
      expect(UserRole.fromJson(null), UserRole.customer);
      for (final role in UserRole.values) {
        expect(UserRole.fromJson(role.apiValue), role);
      }
      expect(UserRole.companyAdmin.label, 'Company admin');
      expect(UserRole.technician.label, 'Technician');
    });

    test('UserStatus fromJson falls back to active', () {
      expect(UserStatus.fromJson('rejected'), UserStatus.rejected);
      expect(UserStatus.fromJson('blocked'), UserStatus.blocked);
      expect(UserStatus.fromJson('weird'), UserStatus.active);
    });

    test('RatingSummary fromJson / toJson', () {
      final rating = RatingSummary.fromJson({'average': 4, 'count': '3'});
      expect(rating.average, 4.0);
      expect(rating.count, 3);
      expect(rating.toJson(), {'average': 4.0, 'count': 3});
      expect(RatingSummary.fromJson(null).count, 0);
    });
  });
}
