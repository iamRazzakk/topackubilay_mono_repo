import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/push_service.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/data/models/technician_profile_model.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/auth_repository.dart';
import 'package:topackubilay/features/auth/controllers/pending_approval_controller.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockSessionService session;
  late MockProfileRepository profile;
  late MockTechnicianRepository technicians;
  late PendingApprovalController controller;

  final pending = userFromSession('auth_session_technician_pending');
  final approved = UserModel.fromJson({...pending.toJson(), 'status': 'active'});
  final rejected = UserModel.fromJson({...pending.toJson(), 'status': 'rejected'});

  setUpAll(registerFallbacks);
  tearDown(Get.reset);

  TechnicianMe me({String? reason}) => TechnicianMe(user: pending, profile: TechnicianProfile(rejectionReason: reason));

  Future<void> open(WidgetTester tester, {UserModel? user, String? reason}) async {
    await pumpRouterHarness(tester, initialRoute: Routes.PENDING_APPROVAL);
    session = fakeSession(user: user ?? pending);
    profile = MockProfileRepository();
    technicians = MockTechnicianRepository();
    when(() => technicians.me()).thenAnswer((_) async => me(reason: reason));
    controller = Get.put(PendingApprovalController(session, profile, technicians));
    tester.binding.scheduleFrame(); // onReady runs after the next frame
    await tester.pump();
    await tester.pump();
  }

  testWidgets('loads the rejection reason on open', (tester) async {
    await open(tester, user: rejected, reason: 'CBE document unreadable');

    verify(() => technicians.me()).called(1);
    expect(controller.rejectionReason.value, 'CBE document unreadable');
    expect(controller.isRejected, isTrue);
    expect(controller.user?.id, pending.id);
  });

  testWidgets('a failing reason lookup is ignored', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.PENDING_APPROVAL);
    session = fakeSession(user: pending);
    profile = MockProfileRepository();
    technicians = MockTechnicianRepository();
    when(() => technicians.me()).thenThrow(const ApiException('Forbidden', statusCode: 403));
    controller = Get.put(PendingApprovalController(session, profile, technicians));
    tester.binding.scheduleFrame();
    await tester.pump();
    await tester.pump();

    expect(controller.rejectionReason.value, isNull);
    expect(controller.isRejected, isFalse);
  });

  testWidgets('still pending → info message, stays, reloads the reason', (tester) async {
    await open(tester);
    when(() => profile.fetch()).thenAnswer((_) async => pending);

    await controller.checkStatus();
    await pumpTransitions(tester);

    verify(() => session.updateUser(pending)).called(1);
    verify(() => technicians.me()).called(2);
    expect(find.text('Your account is still under review.'), findsOneWidget);
    expect(Get.currentRoute, Routes.PENDING_APPROVAL);
    expect(controller.isChecking.value, isFalse);
    await settleSnackbars(tester);
  });

  testWidgets('rejected → rejection message', (tester) async {
    await open(tester);
    when(() => profile.fetch()).thenAnswer((_) async => rejected);

    await controller.checkStatus();
    await pumpTransitions(tester);

    expect(find.text('Your application was rejected.'), findsOneWidget);
    expect(controller.isRejected, isTrue);
    expect(Get.currentRoute, Routes.PENDING_APPROVAL);
    await settleSnackbars(tester);
  });

  testWidgets('approved → main with a welcome message', (tester) async {
    await open(tester);
    when(() => profile.fetch()).thenAnswer((_) async => approved);

    await controller.checkStatus();
    await pumpTransitions(tester);

    verify(() => session.updateUser(approved)).called(1);
    expect(session.currentUser.value?.status, UserStatus.active);
    expect(Get.currentRoute, Routes.MAIN);
    expect(find.text('Your account is approved. Welcome!'), findsOneWidget);
    await settleSnackbars(tester);
  });

  testWidgets('check failure → error snackbar', (tester) async {
    await open(tester);
    when(() => profile.fetch()).thenThrow(const ApiException('Server unavailable', statusCode: 503));

    await controller.checkStatus();
    await pumpTransitions(tester);

    expect(find.text('Server unavailable'), findsOneWidget);
    expect(controller.isChecking.value, isFalse);
    expect(Get.currentRoute, Routes.PENDING_APPROVAL);
    await settleSnackbars(tester);
  });

  testWidgets('logout tells the server, clears the session and goes to login', (tester) async {
    await open(tester);
    final auth = MockAuthRepository();
    when(() => auth.logout()).thenAnswer((_) async {});
    Get.put(PushService());
    Get.put<AuthRepository>(auth);
    when(() => session.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
    when(() => session.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
    Get.put<SessionService>(session);

    await controller.logout();
    await pumpTransitions(tester);

    verify(() => auth.logout()).called(1);
    verify(() => session.clear()).called(1);
    expect(session.currentUser.value, isNull);
    expect(Get.currentRoute, Routes.LOGIN);
  });

  testWidgets('logout still signs out locally when the server call fails', (tester) async {
    await open(tester);
    final auth = MockAuthRepository();
    when(() => auth.logout()).thenThrow(const ApiException('No internet', isNetwork: true));
    Get.put(PushService());
    Get.put<AuthRepository>(auth);
    when(() => session.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
    when(() => session.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
    Get.put<SessionService>(session);

    await controller.logout();
    await pumpTransitions(tester);

    verify(() => session.clear()).called(1);
    expect(Get.currentRoute, Routes.LOGIN);
  });
}
