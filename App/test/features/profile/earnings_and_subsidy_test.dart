import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/link_service.dart';
import 'package:topackubilay/data/models/content_models.dart';
import 'package:topackubilay/data/models/earnings_models.dart';
import 'package:topackubilay/data/repositories/catalog_repository.dart';
import 'package:topackubilay/data/repositories/earnings_repository.dart';
import 'package:topackubilay/features/profile/controllers/earnings_controller.dart';
import 'package:topackubilay/features/profile/controllers/subsidy_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import 'test_support.dart';

void main() {
  late MockLinkService links;

  setUp(() {
    Get.testMode = true;
    links = withLifecycle(MockLinkService());
    when(() => links.openUrl(any())).thenAnswer((_) async => true);
    Get.put<LinkService>(links);
  });

  tearDown(Get.reset);

  group('EarningsController', () {
    late MockEarningsRepository earnings;
    final summary = EarningsSummary.fromJson(loadFixtureMap('earnings_summary'));
    final connect = ConnectStatus.fromJson(loadFixtureMap('connect_status'));
    final payouts = pageFixture('earnings_payouts_page', PayoutModel.fromJson);

    setUp(() {
      earnings = MockEarningsRepository();
      Get.put<EarningsRepository>(earnings);
      when(() => earnings.summary()).thenAnswer((_) async => summary);
      when(() => earnings.connectStatus()).thenAnswer((_) async => connect);
      when(() => earnings.payouts(page: any(named: 'page'))).thenAnswer((_) async => payouts);
    });

    test('loads summary, connect status and payouts', () async {
      final c = Get.put(EarningsController());
      await pumpEventQueue();
      expect(c.summaryState.isSuccess, isTrue);
      expect(c.summary.value.pending, 438.84);
      expect(c.summary.value.pendingJobs, 1);
      expect(c.connect.value.hasAccount, isFalse);
      verify(() => earnings.payouts(page: 1)).called(1);
      expect(c.payouts.items.map((p) => p.id), payouts.items.map((p) => p.id));
      expect(c.payoutsEnabled, isFalse);
      expect(c.canWithdraw, isFalse);
    });

    test('payouts enabled + pending > 0 → can withdraw', () async {
      when(() => earnings.connectStatus()).thenAnswer((_) async => const ConnectStatus(hasAccount: true, payoutsEnabled: true));
      final c = Get.put(EarningsController());
      await pumpEventQueue();
      expect(c.payoutsEnabled, isTrue);
      expect(c.canWithdraw, isTrue);
      c.summary.value = const EarningsSummary(payoutsEnabled: true);
      expect(c.canWithdraw, isFalse);
    });

    test('summary error → error state', () async {
      when(() => earnings.summary()).thenThrow(const ApiException('Stripe unavailable', statusCode: 502));
      final c = Get.put(EarningsController());
      await pumpEventQueue();
      expect(c.summaryState.isError, isTrue);
      expect(c.summaryState.errorMessage.value, 'Stripe unavailable');
    });

    testWidgets('setUpPayouts opens the onboarding link', (tester) async {
      when(() => earnings.onboardingLink()).thenAnswer((_) async => 'https://connect.stripe.com/setup/abc');
      await pumpRouterHarness(tester, initialRoute: Routes.EARNINGS);
      final c = Get.put(EarningsController());
      await c.setUpPayouts();
      verify(() => links.openUrl('https://connect.stripe.com/setup/abc')).called(1);
      expect(c.isOpeningOnboarding.value, isFalse);
    });

    testWidgets('back from Stripe onboarding (app resumed) → status reloaded once', (tester) async {
      when(() => earnings.onboardingLink()).thenAnswer((_) async => 'https://connect.stripe.com/setup/abc');
      await pumpRouterHarness(tester, initialRoute: Routes.EARNINGS);
      final c = Get.put(EarningsController());
      await tester.pump();
      clearInteractions(earnings);

      c.didChangeAppLifecycleState(AppLifecycleState.resumed); // not away yet → nothing
      verifyNever(() => earnings.connectStatus());

      await c.setUpPayouts();
      c.didChangeAppLifecycleState(AppLifecycleState.resumed);
      await tester.pump();
      verify(() => earnings.connectStatus()).called(1);

      c.didChangeAppLifecycleState(AppLifecycleState.resumed); // only once per onboarding
      await tester.pump();
      verifyNever(() => earnings.connectStatus());
    });

    testWidgets('setUpPayouts empty url → error, nothing opened', (tester) async {
      when(() => earnings.onboardingLink()).thenAnswer((_) async => '');
      await pumpRouterHarness(tester, initialRoute: Routes.EARNINGS);
      final c = Get.put(EarningsController());
      await c.setUpPayouts();
      await pumpTransitions(tester);
      expect(find.text('Could not start payout setup. Please try again.'), findsOneWidget);
      verifyNever(() => links.openUrl(any()));
      expect(c.isOpeningOnboarding.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('setUpPayouts server error → message', (tester) async {
      when(() => earnings.onboardingLink()).thenThrow(const ApiException('Connect disabled', statusCode: 400));
      await pumpRouterHarness(tester, initialRoute: Routes.EARNINGS);
      final c = Get.put(EarningsController());
      await c.setUpPayouts();
      await pumpTransitions(tester);
      expect(find.text('Connect disabled'), findsOneWidget);
      verifyNever(() => links.openUrl(any()));
      await settleSnackbars(tester);
    });

    testWidgets('withdraw: dialog cancelled → nothing', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.EARNINGS);
      final c = Get.put(EarningsController());
      await tester.pump();
      final future = c.withdraw();
      await tester.pump();
      expect(find.text('Transfer €438.84 to your payout account?'), findsOneWidget);
      await tapDialogButton(tester, 'Cancel');
      await future;
      verifyNever(() => earnings.withdraw());
    });

    testWidgets('withdraw confirmed → withdraw, snackbar, everything refreshed', (tester) async {
      when(() => earnings.withdraw()).thenAnswer((_) async {});
      await pumpRouterHarness(tester, initialRoute: Routes.EARNINGS);
      final c = Get.put(EarningsController());
      await tester.pump();
      clearInteractions(earnings);
      final future = c.withdraw();
      await tester.pump();
      await tapDialogButton(tester, 'Withdraw');
      await future;
      await pumpTransitions(tester);
      verify(() => earnings.withdraw()).called(1);
      verify(() => earnings.summary()).called(1);
      verify(() => earnings.connectStatus()).called(1);
      verify(() => earnings.payouts(page: 1)).called(1);
      expect(find.text('Withdrawal requested'), findsOneWidget);
      expect(c.isWithdrawing.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('withdraw error → message', (tester) async {
      when(() => earnings.withdraw()).thenThrow(const ApiException('Nothing to withdraw', statusCode: 400));
      await pumpRouterHarness(tester, initialRoute: Routes.EARNINGS);
      final c = Get.put(EarningsController());
      await tester.pump();
      final future = c.withdraw();
      await tester.pump();
      await tapDialogButton(tester, 'Withdraw');
      await future;
      await pumpTransitions(tester);
      expect(find.text('Nothing to withdraw'), findsOneWidget);
      expect(c.isWithdrawing.value, isFalse);
      await settleSnackbars(tester);
    });
  });

  group('SubsidyController', () {
    late MockCatalogRepository catalog;
    final grants = (loadFixture('grants') as List).map((e) => GrantModel.fromJson((e as Map).cast())).toList();

    setUp(() {
      catalog = MockCatalogRepository();
      Get.put<CatalogRepository>(catalog);
      when(() => catalog.grants(region: any(named: 'region'))).thenAnswer((_) async => grants);
    });

    test('loads all grants (region null)', () async {
      final c = Get.put(SubsidyController());
      await pumpEventQueue();
      verify(() => catalog.grants(region: null)).called(1);
      expect(c.grants.map((g) => g.id), grants.map((g) => g.id));
      expect(c.state.isSuccess, isTrue);
    });

    test('selectRegion reloads with the region; same region is a no-op', () async {
      final c = Get.put(SubsidyController());
      await pumpEventQueue();
      when(() => catalog.grants(region: 'flanders')).thenAnswer((_) async => []);
      c.selectRegion(SubsidyController.regions['Flanders']);
      await pumpEventQueue();
      verify(() => catalog.grants(region: 'flanders')).called(1);
      expect(c.region.value, 'flanders');
      expect(c.state.isEmpty, isTrue);

      c.selectRegion('flanders');
      await pumpEventQueue();
      verifyNever(() => catalog.grants(region: 'flanders'));

      c.selectRegion(null);
      await pumpEventQueue();
      verify(() => catalog.grants(region: null)).called(2);
      expect(c.state.isSuccess, isTrue);
    });

    test('error → error state', () async {
      when(() => catalog.grants(region: any(named: 'region'))).thenThrow(const ApiException('Down', statusCode: 500));
      final c = Get.put(SubsidyController());
      await pumpEventQueue();
      expect(c.state.isError, isTrue);
      expect(c.state.errorMessage.value, 'Down');
    });

    test('learnMore opens the url only when present', () async {
      final c = Get.put(SubsidyController());
      await pumpEventQueue();
      c.learnMore(grants.first);
      verify(() => links.openUrl('https://example.com')).called(1);
      c.learnMore(const GrantModel(id: 'x', title: 'No link', amount: 0));
      c.learnMore(const GrantModel(id: 'y', title: 'Empty', amount: 0, learnMoreUrl: ''));
      verifyNever(() => links.openUrl(any()));
    });
  });
}
