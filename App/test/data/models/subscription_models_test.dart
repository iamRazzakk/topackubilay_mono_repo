import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/subscription_models.dart';

import '../../helpers/fixtures.dart';

List<dynamic> loadFixturePackages() => loadFixture('subscription_packages') as List;

void main() {
  test('subscription_packages', () {
    final packages = (loadFixturePackages()).map((item) => SubscriptionPackage.fromJson(asMap(item))).toList();
    expect(packages, hasLength(2));
    final free = packages.first;
    expect(free.id, '6b1ce60fc082ac8fe161fe5e');
    expect(free.packageId, 'free-customer');
    expect(free.name, 'Free Tier');
    expect(free.price, 0);
    expect(free.isFree, isTrue);
    expect(free.currency, 'EUR');
    expect(free.interval, 'monthly');
    expect(free.durationMonths, 1);
    expect(free.periodLabel, 'month');
    expect(free.features, ['1 message per 24 hours', '1 call per 24 hours', 'Register up to 3 assets']);
    expect(free.activeUsers, 0);
    final premium = packages.last;
    expect(premium.packageId, 'premium-customer');
    expect(premium.price, 4.99);
    expect(premium.isFree, isFalse);
    expect(premium.features, hasLength(4));
    expect(premium.features, contains('Unlimited messages'));
  });

  test('periodLabel for multi-month packages', () {
    const yearly = SubscriptionPackage(id: 'y', packageId: 'y', name: 'Y', price: 50, durationMonths: 12);
    expect(yearly.periodLabel, '12 months');
  });

  test('MySubscription parses subscription, package and entitlements', () {
    final mine = MySubscription.fromJson({
      'enabled': true,
      'subscription': {'status': 'active', 'currentPeriodEnd': '2027-01-01T00:00:00.000Z', 'cancelAtPeriodEnd': true},
      'package': {'id': 'premium-customer', 'name': 'Premium Tier'},
      'entitlements': {'premium': true, 'maxAssets': 100, 'dailyMessages': null},
    });
    expect(mine.enabled, isTrue);
    expect(mine.premium, isTrue);
    expect(mine.packageId, 'premium-customer');
    expect(mine.packageName, 'Premium Tier');
    expect(mine.status, 'active');
    expect(mine.currentPeriodEnd!.toUtc(), DateTime.utc(2027));
    expect(mine.cancelAtPeriodEnd, isTrue);
    expect(mine.maxAssets, 100);
    expect(mine.dailyMessages, isNull);

    final none = MySubscription.fromJson({'enabled': false});
    expect(none.enabled, isFalse);
    expect(none.premium, isFalse);
    expect(none.packageId, isNull);
    expect(none.status, isNull);
  });

  test('SubscriptionCheckout', () {
    final checkout = SubscriptionCheckout.fromJson({'clientSecret': 'cs', 'publishableKey': 'pk', 'customerId': 'cus', 'ephemeralKey': 'ek'});
    expect(checkout.clientSecret, 'cs');
    expect(checkout.publishableKey, 'pk');
    expect(checkout.customerId, 'cus');
    expect(checkout.ephemeralKey, 'ek');
  });
}
