import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/repositories/subscription_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late SubscriptionRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = SubscriptionRepository(h.api);
  });

  test('packages parses the list', () async {
    final fixture = h.reply('subscription_packages') as List;

    final packages = await repo.packages();

    expectRequest(h.last, method: 'GET', path: '/subscriptions/packages');
    expect(packages.length, fixture.length);
    expect(packages.first.id, fixture.first['id']);
    expect(packages.first.packageId, fixture.first['packageId']);
    expect(packages.first.name, fixture.first['name']);
    expect(packages.first.features, fixture.first['features']);
  });

  test('mine parses subscription, package and entitlements', () async {
    h.data = {
      'enabled': true,
      'subscription': {'status': 'active', 'currentPeriodEnd': '2027-01-21T00:00:00.000Z', 'cancelAtPeriodEnd': true},
      'package': {'id': 'pk1', 'name': 'Premium'},
      'entitlements': {'premium': true, 'maxAssets': 20, 'dailyMessages': 50},
    };

    final mine = await repo.mine();

    expectRequest(h.last, method: 'GET', path: '/subscriptions/me');
    expect(mine.enabled, isTrue);
    expect(mine.premium, isTrue);
    expect(mine.packageId, 'pk1');
    expect(mine.packageName, 'Premium');
    expect(mine.status, 'active');
    expect(mine.currentPeriodEnd, DateTime.parse('2027-01-21T00:00:00.000Z').toLocal());
    expect(mine.cancelAtPeriodEnd, isTrue);
    expect(mine.maxAssets, 20);
    expect(mine.dailyMessages, 50);
  });

  test('checkout posts the package id and parses sheet params', () async {
    h.data = {'clientSecret': 'seti_secret', 'publishableKey': 'pk_test', 'customerId': 'cus_1', 'ephemeralKey': 'ek_1'};

    final checkout = await repo.checkout('pk1');

    expectRequest(h.last, method: 'POST', path: '/subscriptions/checkout', body: {'packageId': 'pk1'});
    expect(checkout.clientSecret, 'seti_secret');
    expect(checkout.publishableKey, 'pk_test');
    expect(checkout.customerId, 'cus_1');
    expect(checkout.ephemeralKey, 'ek_1');
  });

  test('cancel posts /subscriptions/cancel', () async {
    h.data = null;

    await repo.cancel();

    expectRequest(h.last, method: 'POST', path: '/subscriptions/cancel', body: null);
  });
}
