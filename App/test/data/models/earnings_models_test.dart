import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/earnings_models.dart';

import '../../helpers/fixtures.dart';

void main() {
  test('earnings_summary', () {
    final summary = EarningsSummary.fromJson(loadFixtureMap('earnings_summary'));
    expect(summary.netEarning, 0);
    expect(summary.pending, 438.84);
    expect(summary.paidJobs, 0);
    expect(summary.pendingJobs, 1);
    expect(summary.currency, 'EUR');
    expect(summary.hasPayoutAccount, isFalse);
    expect(summary.payoutsEnabled, isFalse);
  });

  test('earnings_payouts_page', () {
    final page = Paginated.fromJson(loadFixtureMap('earnings_payouts_page'), PayoutModel.fromJson);
    expect(page.items, hasLength(1));
    final payout = page.items.single;
    expect(payout.id, '6b1d088857e4163d36abd1b6');
    expect(payout.amount, 438.84);
    expect(payout.status, 'pending');
    expect(payout.method, 'Stripe');
    expect(payout.jobId, '6b1d088757e4163d36abd1ac');
    expect(payout.transactionId, isNull, reason: 'empty string becomes null');
    expect(payout.createdAt!.toUtc(), DateTime.parse('2026-12-12T08:40:40.987Z'));
  });

  test('connect_status', () {
    final status = ConnectStatus.fromJson(loadFixtureMap('connect_status'));
    expect(status.hasAccount, isFalse);
    expect(status.payoutsEnabled, isFalse);
    expect(status.detailsSubmitted, isFalse);
    expect(status.requirementsDue, isEmpty);

    final ready = ConnectStatus.fromJson({
      'hasAccount': true,
      'payoutsEnabled': true,
      'detailsSubmitted': true,
      'requirementsDue': ['external_account'],
    });
    expect(ready.hasAccount, isTrue);
    expect(ready.payoutsEnabled, isTrue);
    expect(ready.detailsSubmitted, isTrue);
    expect(ready.requirementsDue, ['external_account']);
  });
}
