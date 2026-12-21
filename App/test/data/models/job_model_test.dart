import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/data/models/job_model.dart';

import '../../helpers/fixtures.dart';

DateTime utc(String iso) => DateTime.parse(iso);

void main() {
  group('JobModel.fromJson', () {
    test('job_awaiting_payment parses fields, refs, amounts and tracker', () {
      final job = JobModel.fromJson(loadFixtureMap('job_awaiting_payment'));
      expect(job.id, '6b1d088757e4163d36abd1ac');
      expect(job.code, 'JOB-2026-000002');
      expect(job.title, 'Water tank inspection & seal');
      expect(job.category, 'Certified plumbers');
      expect(job.description, 'Inspection and resealing');
      expect(job.address, 'Grand-Place 1, Brussels');
      expect(job.status, JobStatus.awaitingPayment);
      expect(job.amount, 487.6);
      expect(job.contractor!.id, '6b1d088657e4163d36abd199');
      expect(job.contractor!.type, 'technician');
      expect(job.contractor!.name, 'Tom Technician');
      expect(job.customer!.id, '6b1d088557e4163d36abd198');
      expect(job.customer!.name, 'Claire Customer');
      expect(job.assignedEmployee, isNull);
      expect(job.amounts.subtotal, 460);
      expect(job.amounts.vat, 27.6);
      expect(job.amounts.total, 487.6);
      expect(job.amounts.currency, 'EUR');
      expect(job.amounts.commission, isNull);
      expect(job.amounts.providerAmount, isNull);
      expect(job.tracker, hasLength(5));
      expect(job.tracker.first.key, 'quotation_approved');
      expect(job.tracker.first.title, 'Quotation Approved & Signed');
      expect(job.tracker.first.isCompleted, isTrue);
      expect(job.tracker[1].key, 'deposit_paid');
      expect(job.tracker[1].isCompleted, isFalse);
      expect(job.tracker.map((step) => step.key), ['quotation_approved', 'deposit_paid', 'task_done', 'evidence', 'release_validation']);
      expect(job.evidence, isEmpty);
      expect(job.revisions, isEmpty);
      expect(job.quotationId, '6b1d088757e4163d36abd1a9');
      expect(job.conversationId, '6b1d088757e4163d36abd1a4');
      expect(job.assetId, '6b1d088757e4163d36abd1a3');
      expect(job.invoiceAvailable, isFalse);
      expect(job.canReview, isFalse);
      expect(job.startedAt, isNull);
      expect(job.completedAt, isNull);
      expect(job.createdAt!.toUtc(), utc('2026-12-12T08:40:39.664Z'));
      expect(job.updatedAt!.toUtc(), utc('2026-12-12T08:40:39.664Z'));
    });

    test('awaiting payment getters', () {
      final job = JobModel.fromJson(loadFixtureMap('job_awaiting_payment'));
      expect(job.statusLabel, 'Awaiting payment');
      expect(job.isAwaitingPayment, isTrue);
      expect(job.canStart, isFalse);
      expect(job.isFinished, isFalse);
      expect(job.isInProgress, isFalse);
      expect(job.isEvidenceSubmitted, isFalse);
      expect(job.latestEvidence, isNull);
    });

    test('job_escrow_funded: canStart and tracker progress', () {
      final job = JobModel.fromJson(loadFixtureMap('job_escrow_funded'));
      expect(job.status, JobStatus.escrowFunded);
      expect(job.statusLabel, 'Escrow funded');
      expect(job.canStart, isTrue);
      expect(job.isAwaitingPayment, isFalse);
      expect(job.isFinished, isFalse);
      expect(job.tracker[1].isCompleted, isTrue);
      expect(job.updatedAt!.toUtc(), utc('2026-12-12T08:40:40.517Z'));
    });

    test('job_evidence_submitted_technician_view: provider amounts and evidence', () {
      final job = JobModel.fromJson(loadFixtureMap('job_evidence_submitted_technician_view'));
      expect(job.status, JobStatus.evidenceSubmitted);
      expect(job.statusLabel, 'Evidence submitted');
      expect(job.isEvidenceSubmitted, isTrue);
      expect(job.canStart, isFalse);
      expect(job.isFinished, isFalse);
      expect(job.amounts.commission, 48.76);
      expect(job.amounts.providerAmount, 438.84);
      expect(job.evidence, hasLength(1));
      final evidence = job.latestEvidence!;
      expect(evidence.id, '6b1d088857e4163d36abd1af');
      expect(evidence.note, 'Seal replaced');
      expect(evidence.summary, 'Tank inspected, inlet seal replaced');
      expect(evidence.photos, isEmpty);
      expect(evidence.submittedAt!.toUtc(), utc('2026-12-12T08:40:40.845Z'));
      expect(job.startedAt!.toUtc(), utc('2026-12-12T08:40:40.817Z'));
      expect(job.evidenceSubmittedAt!.toUtc(), utc('2026-12-12T08:40:40.846Z'));
      expect(job.completedAt, isNull);
    });

    test('job_completed: finished, invoice and review available', () {
      final job = JobModel.fromJson(loadFixtureMap('job_completed'));
      expect(job.status, JobStatus.completed);
      expect(job.statusLabel, 'Completed');
      expect(job.isFinished, isTrue);
      expect(job.canStart, isFalse);
      expect(job.invoiceAvailable, isTrue);
      expect(job.canReview, isTrue);
      expect(job.completedAt!.toUtc(), utc('2026-12-12T08:40:40.890Z'));
      expect(job.tracker.every((step) => step.isCompleted), isTrue);
      expect(job.latestEvidence!.id, '6b1d088857e4163d36abd1af');
    });

    test('jobs_page_customer parses as a Paginated<JobModel>', () {
      final page = Paginated.fromJson(loadFixtureMap('jobs_page_customer'), JobModel.fromJson);
      expect(page.items, hasLength(1));
      expect(page.items.single.id, '6b1d088757e4163d36abd1ac');
      expect(page.items.single.status, JobStatus.completed);
      expect(page.items.single.amount, 487.6);
      expect(page.page, 1);
      expect(page.limit, 10);
      expect(page.total, 1);
      expect(page.totalPages, 1);
      expect(page.hasMore, isFalse);
    });
  });

  group('JobStatus.label', () {
    test('maps every known status and falls back to the raw value', () {
      expect(JobStatus.label(JobStatus.assigned), 'Assigned');
      expect(JobStatus.label(JobStatus.inProgress), 'In progress');
      expect(JobStatus.label(JobStatus.paidOut), 'Paid out');
      expect(JobStatus.label(JobStatus.disputed), 'Disputed');
      expect(JobStatus.label(JobStatus.refunded), 'Refunded');
      expect(JobStatus.label(JobStatus.cancelled), 'Cancelled');
      expect(JobStatus.label('SOMETHING_NEW'), 'SOMETHING_NEW');
    });

    test('derived getters for other statuses', () {
      JobModel withStatus(String status) => JobModel(id: '1', code: 'c', title: 't', status: status, amount: 0);
      expect(withStatus(JobStatus.assigned).canStart, isTrue);
      expect(withStatus(JobStatus.inProgress).isInProgress, isTrue);
      expect(withStatus(JobStatus.paidOut).isFinished, isTrue);
      expect(withStatus(JobStatus.refunded).isFinished, isTrue);
      expect(withStatus(JobStatus.cancelled).isFinished, isTrue);
      expect(withStatus(JobStatus.disputed).isFinished, isFalse);
    });
  });

  group('TrackerStep / JobRevision', () {
    test('TrackerStep reads at or completedAt', () {
      final a = TrackerStep.fromJson({'key': 'k', 'title': 'T', 'isCompleted': true, 'at': '2026-01-01T00:00:00.000Z'});
      final b = TrackerStep.fromJson({'key': 'k', 'title': 'T', 'completedAt': '2026-01-02T00:00:00.000Z', 'subtitle': 'S'});
      expect(a.at!.toUtc(), utc('2026-01-01T00:00:00.000Z'));
      expect(b.at!.toUtc(), utc('2026-01-02T00:00:00.000Z'));
      expect(b.isCompleted, isFalse);
      expect(b.subtitle, 'S');
    });

    test('JobRevision reads createdAt or requestedAt', () {
      final revision = JobRevision.fromJson({'text': 'Redo', 'requestedAt': '2026-01-03T00:00:00.000Z'});
      expect(revision.text, 'Redo');
      expect(revision.createdAt!.toUtc(), utc('2026-01-03T00:00:00.000Z'));
    });
  });

  group('AcceptQuotationResult', () {
    test('accept_quotation_result: job, no payment, paymentError', () {
      final result = AcceptQuotationResult.fromJson(loadFixtureMap('accept_quotation_result'));
      expect(result.job.id, '6b1d088757e4163d36abd1ac');
      expect(result.job.isAwaitingPayment, isTrue);
      expect(result.job.amounts.total, 487.6);
      expect(result.payment, isNull);
      expect(result.paymentError, 'Payment could not be started. Try again from the job.');
    });

    test('parses payment params when present', () {
      final json = loadFixtureMap('accept_quotation_result')
        ..['payment'] = {
          'clientSecret': 'pi_secret',
          'amount': 487.6,
          'publishableKey': 'pk_test',
          'paymentIntentId': 'pi_1',
          'ephemeralKey': 'ek_1',
          'customerId': 'cus_1',
        }
        ..['paymentError'] = null;
      final result = AcceptQuotationResult.fromJson(json);
      expect(result.paymentError, isNull);
      final payment = result.payment!;
      expect(payment.clientSecret, 'pi_secret');
      expect(payment.amount, 487.6);
      expect(payment.publishableKey, 'pk_test');
      expect(payment.paymentIntentId, 'pi_1');
      expect(payment.ephemeralKey, 'ek_1');
      expect(payment.customerId, 'cus_1');
      expect(payment.currency, 'EUR');
    });
  });

  test('InvoiceModel parses invoice fixture', () {
    final invoice = InvoiceModel.fromJson(loadFixtureMap('invoice'));
    expect(invoice.number, 'INV-2026-000003');
    expect(invoice.url, startsWith('http://localhost:9000/belwork-private/invoices/'));
    expect(invoice.url, contains('.pdf'));
    expect(invoice.issuedAt!.toUtc(), utc('2026-12-12T08:40:41.093Z'));
  });
}
