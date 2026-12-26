import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/core/services/link_service.dart';
import 'package:topackubilay/core/services/payment_service.dart';
import 'package:topackubilay/data/models/earnings_models.dart';
import 'package:topackubilay/data/models/subscription_models.dart';
import 'package:topackubilay/data/repositories/earnings_repository.dart';
import 'package:topackubilay/data/repositories/subscription_repository.dart';
import 'package:topackubilay/features/profile/controllers/earnings_controller.dart';
import 'package:topackubilay/features/profile/controllers/subscription_controller.dart';
import 'package:topackubilay/features/profile/views/payout_history_view.dart';
import 'package:topackubilay/features/profile/views/subscription_view.dart';

import '../features/home/lifecycle_support.dart';
import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

Future<void> _scrollAndCheck(WidgetTester tester) async {
  final scrollable = find.byType(Scrollable);
  if (scrollable.evaluate().isEmpty) return;
  for (var i = 0; i < 6; i++) {
    await tester.drag(scrollable.first, const Offset(0, -800));
    await tester.pump();
    expectNoOverflow(tester);
  }
}

void main() {
  setUp(() => Get.testMode = true);
  tearDown(Get.reset);

  group('SubscriptionView', () {
    final fixture = (loadFixture('subscription_packages') as List)
        .cast<Map<String, dynamic>>();
    List<SubscriptionPackage> longPackages() => [
      for (final (i, name) in [longText, longWord, longName].indexed)
        SubscriptionPackage.fromJson({
          ...fixture[i == 0 ? 0 : 1],
          'id': 'p$i',
          'packageId': 'pkg-$i',
          'name': name,
          'price': i == 0 ? 0 : 123456789.99,
          'durationMonths': i == 2 ? 120 : 1,
          'features': [longText, longWord, 'Unlimited messages'],
        }),
    ];

    for (final premium in [true, false]) {
      overflowMatrix(
        'long packages, ${premium ? 'premium' : 'free'} current plan',
        (tester, size, locale) async {
          final subscriptions = MockSubscriptionRepository();
          final packages = longPackages();
          when(
            () => subscriptions.packages(),
          ).thenAnswer((_) async => packages);
          when(() => subscriptions.mine()).thenAnswer(
            (_) async => MySubscription.fromJson({
              'enabled': true,
              'package': {
                'id': premium ? 'p1' : 'p0',
                'name': premium ? longWord : longText,
              },
              'subscription': {
                'status': premium
                    ? 'some_very_long_unknown_subscription_status_value'
                    : 'past_due',
                'currentPeriodEnd': '2027-01-01T00:00:00.000Z',
                'cancelAtPeriodEnd': !premium,
              },
              'entitlements': {
                'premium': premium,
                'maxAssets': 123456,
                'dailyMessages': 987654,
              },
            }),
          );
          Get.put<SubscriptionRepository>(subscriptions);
          Get.put<PaymentService>(MockPaymentService());
          Get.put(SubscriptionController());
          await pumpForOverflow(
            tester,
            const SubscriptionView(),
            size: size,
            locale: locale,
          );
          expectNoOverflow(tester);
          expect(find.text(longText), findsWidgets);
          await _scrollAndCheck(tester);
        },
      );
    }
  });

  group('PayoutHistoryView', () {
    for (final enabled in [true, false]) {
      overflowMatrix(
        'huge amounts, payouts ${enabled ? 'enabled' : 'not set up'}',
        (tester, size, locale) async {
          final earnings = MockEarningsRepository();
          final links = withLifecycle(MockLinkService());
          when(() => earnings.summary()).thenAnswer(
            (_) async => EarningsSummary.fromJson({
              ...loadFixtureMap('earnings_summary'),
              'netEarning': 123456789.99,
              'pending': 987654321.99,
              'paidJobs': 123456,
              'pendingJobs': 98765,
              'payoutsEnabled': enabled,
            }),
          );
          when(() => earnings.connectStatus()).thenAnswer(
            (_) async => ConnectStatus.fromJson({
              ...loadFixtureMap('connect_status'),
              'hasAccount': true,
              'payoutsEnabled': enabled,
            }),
          );
          final payout =
              (loadFixtureMap('earnings_payouts_page')['items'] as List).first
                  as Map<String, dynamic>;
          when(() => earnings.payouts(page: any(named: 'page'))).thenAnswer(
            (_) async => pageOf([
              for (final (status, method) in [
                ('in_transit', 'instant'),
                ('some_very_long_unknown_payout_status', longWord),
                ('processing', longText),
              ])
                PayoutModel.fromJson({
                  ...payout,
                  'amount': 987654321.99,
                  'status': status,
                  'method': method,
                }),
            ]),
          );
          Get.put<EarningsRepository>(earnings);
          Get.put<LinkService>(links);
          Get.put(EarningsController());
          await pumpForOverflow(
            tester,
            const PayoutHistoryView(),
            size: size,
            locale: locale,
          );
          expectNoOverflow(tester);
          expect(find.byIcon(Icons.payments_outlined), findsWidgets);
          await _scrollAndCheck(tester);
        },
      );
    }
  });
}
