import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/app/middlewares/auth_middleware.dart';
import 'package:topackubilay/app/routes/app_routes.dart';

void main() {
  group('AuthMiddleware', () {
    test('signed-out users go to login', () {
      expect(AuthMiddleware.target(route: Routes.MAIN, isLoggedIn: false, isPendingTechnician: false), Routes.LOGIN);
    });

    test('signed-in users pass', () {
      expect(AuthMiddleware.target(route: Routes.MAIN, isLoggedIn: true, isPendingTechnician: false), isNull);
    });

    test('pending technicians are held on the approval screen', () {
      expect(AuthMiddleware.target(route: Routes.MAIN, isLoggedIn: true, isPendingTechnician: true), Routes.PENDING_APPROVAL);
      expect(AuthMiddleware.target(route: Routes.PENDING_APPROVAL, isLoggedIn: true, isPendingTechnician: true), isNull);
    });
  });

  group('GuestMiddleware', () {
    test('signed-out users stay on login/register', () {
      expect(GuestMiddleware.target(isLoggedIn: false, isPendingTechnician: false), isNull);
    });

    test('signed-in users skip to their home', () {
      expect(GuestMiddleware.target(isLoggedIn: true, isPendingTechnician: false), Routes.MAIN);
      expect(GuestMiddleware.target(isLoggedIn: true, isPendingTechnician: true), Routes.PENDING_APPROVAL);
    });
  });
}
