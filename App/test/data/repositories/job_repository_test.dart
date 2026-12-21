import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';

import 'repo_harness.dart';

void main() {
  late RepoHarness h;
  late JobRepository repo;

  setUp(() {
    h = RepoHarness();
    repo = JobRepository(h.api);
  });

  void expectJob(JobModel job, Map fixture) {
    expect(job.id, fixture['id']);
    expect(job.code, fixture['code']);
    expect(job.title, fixture['title']);
    expect(job.status, fixture['status']);
  }

  test('list without statuses sends paging only', () async {
    final fixture = h.reply('jobs_page_customer') as Map;

    final page = await repo.list();

    expectRequest(h.last, method: 'GET', path: '/jobs', query: {'page': 1, 'limit': 10});
    final items = fixture['items'] as List;
    expect(page.items.length, items.length);
    expect(page.items.first.id, items.first['id']);
    expect(page.total, fixture['meta']['total']);
  });

  test('list joins statuses with commas', () async {
    h.reply('jobs_page_customer');

    await repo.list(page: 2, statuses: ['IN_PROGRESS', 'ASSIGNED']);

    expectRequest(h.last, method: 'GET', path: '/jobs', query: {'page': 2, 'limit': 10, 'status': 'IN_PROGRESS,ASSIGNED'});
  });

  test('get fetches one job', () async {
    final fixture = h.reply('job_escrow_funded') as Map;

    expectJob(await repo.get('j1'), fixture);
    expectRequest(h.last, method: 'GET', path: '/jobs/j1');
  });

  test('acceptQuotation posts with a generated Idempotency-Key and parses job + payment', () async {
    final fixture = h.reply('accept_quotation_result') as Map;

    final result = await repo.acceptQuotation('q1');

    expectRequest(h.last, method: 'POST', path: '/quotations/q1/accept', body: null, idempotent: true);
    expectJob(result.job, fixture['job'] as Map);
    final payment = fixture['payment'] as Map?;
    if (payment == null) {
      expect(result.payment, isNull);
    } else {
      expect(result.payment?.clientSecret, payment['clientSecret']);
      expect(result.payment?.amount, (payment['amount'] as num).toDouble());
    }
    expect(result.paymentError, fixture['paymentError']);
  });

  test('acceptQuotation reuses the given Idempotency-Key', () async {
    h.reply('accept_quotation_result');

    await repo.acceptQuotation('q1', idempotencyKey: 'key-1');

    expect(h.last.headers['Idempotency-Key'], 'key-1');
  });

  test('declineQuotation posts without an Idempotency-Key', () async {
    h.data = null;

    await repo.declineQuotation('q1');

    expectRequest(h.last, method: 'POST', path: '/quotations/q1/decline', body: null);
  });

  test('payment posts with an Idempotency-Key and parses the sheet params', () async {
    h.data = {
      'clientSecret': 'pi_secret',
      'amount': 487.6,
      'publishableKey': 'pk_test',
      'paymentIntentId': 'pi_1',
      'ephemeralKey': 'ek_1',
      'customerId': 'cus_1',
      'currency': 'EUR',
    };

    final params = await repo.payment('j1');

    expectRequest(h.last, method: 'POST', path: '/jobs/j1/payment', body: null, idempotent: true);
    expect(params.clientSecret, 'pi_secret');
    expect(params.amount, 487.6);
    expect(params.publishableKey, 'pk_test');
    expect(params.paymentIntentId, 'pi_1');
    expect(params.ephemeralKey, 'ek_1');
    expect(params.customerId, 'cus_1');
    expect(params.currency, 'EUR');
  });

  test('payment reuses the given Idempotency-Key', () async {
    h.data = {'clientSecret': 's', 'amount': 1};

    await repo.payment('j1', idempotencyKey: 'key-2');

    expect(h.last.headers['Idempotency-Key'], 'key-2');
  });

  test('cancel posts /cancel', () async {
    final fixture = h.reply('job_awaiting_payment') as Map;

    expectJob(await repo.cancel('j1'), fixture);
    expectRequest(h.last, method: 'POST', path: '/jobs/j1/cancel', body: null);
  });

  test('start posts /start', () async {
    final fixture = h.reply('job_escrow_funded') as Map;

    expectJob(await repo.start('j1'), fixture);
    expectRequest(h.last, method: 'POST', path: '/jobs/j1/start', body: null);
  });

  test('submitEvidence posts note, summary and photo keys', () async {
    final fixture = h.reply('job_evidence_submitted_technician_view') as Map;

    final job = await repo.submitEvidence('j1', note: 'Done', summary: 'Sealed', photoKeys: ['k1', 'k2']);

    expectRequest(h.last,
        method: 'POST', path: '/jobs/j1/evidence', body: {'note': 'Done', 'summary': 'Sealed', 'photoKeys': ['k1', 'k2']});
    expectJob(job, fixture);
  });

  test('submitEvidence omits null note and summary', () async {
    h.reply('job_evidence_submitted_technician_view');

    await repo.submitEvidence('j1');

    expectRequest(h.last, method: 'POST', path: '/jobs/j1/evidence', body: {'photoKeys': <String>[]});
  });

  test('requestRevision posts the text', () async {
    final fixture = h.reply('job_escrow_funded') as Map;

    expectJob(await repo.requestRevision('j1', 'Redo the seal'), fixture);
    expectRequest(h.last, method: 'POST', path: '/jobs/j1/revision', body: {'text': 'Redo the seal'});
  });

  test('validate posts the note with an Idempotency-Key', () async {
    final fixture = h.reply('job_completed') as Map;

    final job = await repo.validate('j1', note: 'Great');

    expectRequest(h.last, method: 'POST', path: '/jobs/j1/validate', body: {'note': 'Great'}, idempotent: true);
    expectJob(job, fixture);
  });

  test('validate without note sends an empty body', () async {
    h.reply('job_completed');

    await repo.validate('j1');

    expectRequest(h.last, method: 'POST', path: '/jobs/j1/validate', body: <String, dynamic>{}, idempotent: true);
  });

  test('dispute posts the reason', () async {
    final fixture = h.reply('job_escrow_funded') as Map;

    expectJob(await repo.dispute('j1', 'Not done'), fixture);
    expectRequest(h.last, method: 'POST', path: '/jobs/j1/dispute', body: {'reason': 'Not done'});
  });

  test('invoice parses the invoice', () async {
    final fixture = h.reply('invoice') as Map;

    final invoice = await repo.invoice('j1');

    expectRequest(h.last, method: 'GET', path: '/jobs/j1/invoice');
    expect(invoice.number, fixture['number']);
    expect(invoice.url, fixture['url']);
    expect(invoice.issuedAt, DateTime.parse(fixture['issuedAt'] as String).toLocal());
  });
}
