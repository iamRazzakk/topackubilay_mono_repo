import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/features/main_nav/controllers/main_nav_controller.dart';
import 'package:topackubilay/features/main_nav/models/nav_tab.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  final customer = userFromSession('auth_session_customer');
  final employee = userFromSession('auth_session_employee');
  final technician = userFromSession('auth_session_technician_pending');

  tearDown(Get.reset);

  group('NavTab.forRole', () {
    test('customer: home, activity, planner, chat, profile', () {
      final tabs = NavTab.forRole(UserRole.customer);
      expect(tabs.map((tab) => tab.id), ['home', 'activity', 'planner', 'chat', 'profile']);
      expect(tabs.map((tab) => tab.label), ['Home', 'Activity', 'Planner', 'Chat', 'Profile']);
    });

    test('technician: opportunities, manage, agenda, chat, profile', () {
      final tabs = NavTab.forRole(UserRole.technician);
      expect(tabs.map((tab) => tab.id), ['opportunities', 'manage', 'agenda', 'chat', 'profile']);
      expect(tabs.map((tab) => tab.label), ['Home', 'Manage', 'Planner', 'Chat', 'Profile']);
    });

    test('employee: agenda, chat, profile', () {
      final tabs = NavTab.forRole(UserRole.employee);
      expect(tabs.map((tab) => tab.id), ['agenda', 'chat', 'profile']);
      expect(tabs.map((tab) => tab.label), ['Agenda', 'Chat', 'Profile']);
    });

    test('no role / other roles fall back to the customer tabs', () {
      expect(NavTab.forRole(null).map((tab) => tab.id), ['home', 'activity', 'planner', 'chat', 'profile']);
      expect(NavTab.forRole(UserRole.admin).map((tab) => tab.id), ['home', 'activity', 'planner', 'chat', 'profile']);
    });

    test('every tab has an svg icon', () {
      for (final role in [UserRole.customer, UserRole.technician, UserRole.employee]) {
        for (final tab in NavTab.forRole(role)) {
          expect(tab.icon, endsWith('.svg'), reason: '${role.name}/${tab.id}');
        }
      }
    });
  });

  group('MainNavController', () {
    Future<MainNavController> open(WidgetTester tester, UserModel user, {Map<String, dynamic>? arguments}) async {
      await pumpRouterHarness(tester);
      Get.toNamed(Routes.MAIN, arguments: arguments);
      await pumpTransitions(tester);
      final session = fakeSession(user: user);
      return Get.put(MainNavController(session));
    }

    testWidgets('builds the tabs for the role, first tab selected', (tester) async {
      final controller = await open(tester, customer);
      expect(controller.tabs.map((tab) => tab.id), ['home', 'activity', 'planner', 'chat', 'profile']);
      expect(controller.index.value, 0);
    });

    testWidgets('opens the tab given in the route arguments', (tester) async {
      final controller = await open(tester, employee, arguments: {'tab': 'chat'});
      expect(controller.tabs.map((tab) => tab.id), ['agenda', 'chat', 'profile']);
      expect(controller.index.value, 1);
    });

    testWidgets('unknown tab argument keeps the first tab', (tester) async {
      final controller = await open(tester, customer, arguments: {'tab': 'nope'});
      expect(controller.index.value, 0);
    });

    testWidgets('select ignores out-of-range indexes', (tester) async {
      final controller = await open(tester, customer);
      controller.select(3);
      expect(controller.index.value, 3);
      controller.select(9);
      expect(controller.index.value, 3);
      controller.select(-1);
      expect(controller.index.value, 3);
    });

    testWidgets('handleBack goes to the first tab before leaving', (tester) async {
      final controller = await open(tester, customer);
      controller.select(2);

      expect(controller.handleBack(), isFalse);
      expect(controller.index.value, 0);
      expect(controller.handleBack(), isTrue);
    });

    testWidgets('a role change rebuilds the tabs and resets the index', (tester) async {
      await pumpRouterHarness(tester);
      final session = fakeSession(user: customer);
      final controller = Get.put(MainNavController(session));
      controller.select(4);

      session.currentUser.value = technician;
      await tester.pump();

      expect(controller.tabs.map((tab) => tab.id), ['opportunities', 'manage', 'agenda', 'chat', 'profile']);
      expect(controller.index.value, 0);

      session.currentUser.value = employee;
      await tester.pump();
      expect(controller.tabs.map((tab) => tab.id), ['agenda', 'chat', 'profile']);
    });

    testWidgets('same role or sign-out keeps the tabs', (tester) async {
      await pumpRouterHarness(tester);
      final session = fakeSession(user: customer);
      final controller = Get.put(MainNavController(session));
      controller.select(2);

      session.currentUser.value = UserModel.fromJson({...customer.toJson(), 'name': 'Renamed'});
      await tester.pump();
      expect(controller.index.value, 2);

      session.currentUser.value = null;
      await tester.pump();
      expect(controller.tabs.length, 5);
      expect(controller.index.value, 2);
    });
  });
}
