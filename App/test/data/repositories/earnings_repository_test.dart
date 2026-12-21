import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/repositories/earnings_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late EarningsRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = EarningsRepository(h.api);
  });

  test('summary parses the summary', () async {
    final fixture = h.reply('earnings_summary') as Map;

    final summary = await repo.summary();

    expectRequest(h.last, method: 'GET', path: '/earnings/summary');
    expect(summary.netEarning, (fixture['netEarning'] as num).toDouble());
    expect(summary.pending, (fixture['pending'] as num).toDouble());
    expect(summary.paidJobs, fixture['paidJobs']);
    expect(summary.pendingJobs, fixture['pendingJobs']);
    expect(summary.currency, fixture['currency']);
    expect(summary.hasPayoutAccount, fixture['hasPayoutAccount']);
    expect(summary.payoutsEnabled, fixture['payoutsEnabled']);
  });

  test('payouts gets the page', () async {
    final fixture = h.reply('earnings_payouts_page') as Map;

    final page = await repo.payouts(page: 2);

    expectRequest(h.last, method: 'GET', path: '/earnings/payouts', query: {'page': 2, 'limit': 10});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    if (items.isNotEmpty) expect(page.items.first.id, items.first['id']);
    expect(page.total, fixture['meta']['total']);
  });

  test('withdraw posts with an Idempotency-Key, new for each call', () async {
    h.data = null;

    await repo.withdraw();
    await repo.withdraw();

    expectRequest(h.requests[0], method: 'POST', path: '/earnings/withdraw', body: null, idempotent: true);
    expectRequest(h.requests[1], method: 'POST', path: '/earnings/withdraw', body: null, idempotent: true);
    expect(h.requests[0].headers['Idempotency-Key'], isNot(h.requests[1].headers['Idempotency-Key']));
  });

  test('connectStatus parses the status', () async {
    final fixture = h.reply('connect_status') as Map;

    final status = await repo.connectStatus();

    expectRequest(h.last, method: 'GET', path: '/connect/status');
    expect(status.hasAccount, fixture['hasAccount']);
    expect(status.payoutsEnabled, fixture['payoutsEnabled']);
    expect(status.detailsSubmitted, fixture['detailsSubmitted']);
    expect(status.requirementsDue, fixture['requirementsDue']);
  });

  test('onboardingLink posts and returns the url', () async {
    h.data = {'url': 'https://connect.stripe.com/setup/x'};

    final url = await repo.onboardingLink();

    expectRequest(h.last, method: 'POST', path: '/connect/onboarding-link', body: null);
    expect(url, 'https://connect.stripe.com/setup/x');
  });

  test('dashboardLink posts and returns the url', () async {
    h.data = {'url': 'https://connect.stripe.com/express/y'};

    final url = await repo.dashboardLink();

    expectRequest(h.last, method: 'POST', path: '/connect/dashboard-link', body: null);
    expect(url, 'https://connect.stripe.com/express/y');
  });
}
