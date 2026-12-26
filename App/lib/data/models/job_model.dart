import '../../core/l10n/l10n.dart';
import '../../core/network/api_response.dart';
import 'common_models.dart';

/// Backend job statuses (escrow lifecycle).
class JobStatus {
  JobStatus._();

  static const awaitingPayment = 'AWAITING_PAYMENT';
  static const escrowFunded = 'ESCROW_FUNDED';
  static const assigned = 'ASSIGNED';
  static const inProgress = 'IN_PROGRESS';
  static const evidenceSubmitted = 'EVIDENCE_SUBMITTED';
  static const completed = 'COMPLETED';
  static const paidOut = 'PAID_OUT';
  static const disputed = 'DISPUTED';
  static const refunded = 'REFUNDED';
  static const cancelled = 'CANCELLED';

  static String label(String status) => switch (status) {
        awaitingPayment => l10n.modelsJobAwaitingPayment,
        escrowFunded => l10n.modelsJobEscrowFunded,
        assigned => l10n.modelsJobAssigned,
        inProgress => l10n.modelsJobInProgress,
        evidenceSubmitted => l10n.modelsJobEvidenceSubmitted,
        completed => l10n.modelsJobCompleted,
        paidOut => l10n.modelsJobPaidOut,
        disputed => l10n.modelsJobDisputed,
        refunded => l10n.modelsJobRefunded,
        cancelled => l10n.modelsJobCancelled,
        _ => status,
      };
}

class JobAmounts {
  const JobAmounts({this.subtotal = 0, this.vat = 0, this.total = 0, this.commission, this.providerAmount, this.currency = 'EUR'});

  factory JobAmounts.fromJson(Object? json) {
    final map = asMap(json);
    return JobAmounts(
      subtotal: asDouble(map['subtotal']),
      vat: asDouble(map['vat']),
      total: asDouble(map['total']),
      commission: asDoubleOrNull(map['commission']),
      providerAmount: asDoubleOrNull(map['providerAmount']),
      currency: asString(map['currency'], 'EUR'),
    );
  }

  final double subtotal;
  final double vat;
  final double total;

  /// Provider view only.
  final double? commission;
  final double? providerAmount;
  final String currency;
}

class TrackerStep {
  const TrackerStep({required this.key, required this.title, required this.isCompleted, this.subtitle, this.at});

  factory TrackerStep.fromJson(JsonMap json) => TrackerStep(
        key: asString(json['key']),
        title: asString(json['title']),
        subtitle: asStringOrNull(json['subtitle']),
        isCompleted: asBool(json['isCompleted']),
        at: asDate(json['at'] ?? json['completedAt']),
      );

  final String key;
  final String title;
  final String? subtitle;
  final bool isCompleted;
  final DateTime? at;
}

class JobEvidence {
  const JobEvidence({required this.id, this.note, this.summary, this.photos = const [], this.submittedAt});

  factory JobEvidence.fromJson(JsonMap json) => JobEvidence(
        id: asString(json['id']),
        note: asStringOrNull(json['note']),
        summary: asStringOrNull(json['summary']),
        photos: asStringList(json['photos']),
        submittedAt: asDate(json['submittedAt']),
      );

  final String id;
  final String? note;
  final String? summary;
  final List<String> photos;
  final DateTime? submittedAt;
}

class JobRevision {
  const JobRevision({required this.text, this.createdAt});

  factory JobRevision.fromJson(JsonMap json) =>
      JobRevision(text: asString(json['text']), createdAt: asDate(json['createdAt'] ?? json['requestedAt']));

  final String text;
  final DateTime? createdAt;
}

class JobModel {
  const JobModel({
    required this.id,
    required this.code,
    required this.title,
    required this.status,
    required this.amount,
    this.category,
    this.description,
    this.address,
    this.contractor,
    this.customer,
    this.assignedEmployee,
    this.amounts = const JobAmounts(),
    this.tracker = const [],
    this.evidence = const [],
    this.revisions = const [],
    this.quotationId,
    this.conversationId,
    this.assetId,
    this.scheduledFor,
    this.startedAt,
    this.evidenceSubmittedAt,
    this.completedAt,
    this.invoiceAvailable = false,
    this.canReview = false,
    this.createdAt,
    this.updatedAt,
  });

  factory JobModel.fromJson(JsonMap json) => JobModel(
        id: asString(json['id']),
        code: asString(json['code']),
        title: asString(json['title']),
        status: asString(json['status']),
        amount: asDouble(json['amount']),
        category: asStringOrNull(json['category']),
        description: asStringOrNull(json['description']),
        address: asStringOrNull(json['address']),
        contractor: json['contractor'] == null ? null : PartyRef.fromJson(json['contractor']),
        customer: json['customer'] == null ? null : PartyRef.fromJson(json['customer']),
        assignedEmployee: json['assignedEmployee'] == null ? null : PartyRef.fromJson(json['assignedEmployee']),
        amounts: JobAmounts.fromJson(json['amounts']),
        tracker: asMapList(json['tracker']).map(TrackerStep.fromJson).toList(),
        evidence: asMapList(json['evidence']).map(JobEvidence.fromJson).toList(),
        revisions: asMapList(json['revisions']).map(JobRevision.fromJson).toList(),
        quotationId: asStringOrNull(json['quotationId']),
        conversationId: asStringOrNull(json['conversationId']),
        assetId: asStringOrNull(json['assetId']),
        scheduledFor: asDate(json['scheduledFor']),
        startedAt: asDate(json['startedAt']),
        evidenceSubmittedAt: asDate(json['evidenceSubmittedAt']),
        completedAt: asDate(json['completedAt']),
        invoiceAvailable: asBool(json['invoiceAvailable']),
        canReview: asBool(json['canReview']),
        createdAt: asDate(json['createdAt']),
        updatedAt: asDate(json['updatedAt']),
      );

  final String id;
  final String code;
  final String title;
  final String status;
  final double amount;
  final String? category;
  final String? description;
  final String? address;
  final PartyRef? contractor;
  final PartyRef? customer;
  final PartyRef? assignedEmployee;
  final JobAmounts amounts;
  final List<TrackerStep> tracker;
  final List<JobEvidence> evidence;
  final List<JobRevision> revisions;
  final String? quotationId;
  final String? conversationId;
  final String? assetId;
  final DateTime? scheduledFor;
  final DateTime? startedAt;
  final DateTime? evidenceSubmittedAt;
  final DateTime? completedAt;
  final bool invoiceAvailable;
  final bool canReview;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  String get statusLabel => JobStatus.label(status);
  bool get isAwaitingPayment => status == JobStatus.awaitingPayment;
  bool get isEvidenceSubmitted => status == JobStatus.evidenceSubmitted;
  bool get isFinished => const {JobStatus.completed, JobStatus.paidOut, JobStatus.refunded, JobStatus.cancelled}.contains(status);

  /// Provider can start (escrow funded or assigned).
  bool get canStart => status == JobStatus.escrowFunded || status == JobStatus.assigned;
  bool get isInProgress => status == JobStatus.inProgress;
  JobEvidence? get latestEvidence => evidence.isEmpty ? null : evidence.last;
}

/// PaymentSheet parameters from `POST /jobs/:id/payment` (and quotation accept).
class PaymentSheetParams {
  const PaymentSheetParams({
    required this.clientSecret,
    required this.amount,
    this.publishableKey,
    this.paymentIntentId,
    this.ephemeralKey,
    this.customerId,
    this.currency = 'EUR',
  });

  factory PaymentSheetParams.fromJson(JsonMap json) => PaymentSheetParams(
        clientSecret: asString(json['clientSecret']),
        amount: asDouble(json['amount']),
        publishableKey: asStringOrNull(json['publishableKey']),
        paymentIntentId: asStringOrNull(json['paymentIntentId']),
        ephemeralKey: asStringOrNull(json['ephemeralKey']),
        customerId: asStringOrNull(json['customerId']),
        currency: asString(json['currency'], 'EUR'),
      );

  final String clientSecret;
  final double amount;
  final String? publishableKey;
  final String? paymentIntentId;
  final String? ephemeralKey;
  final String? customerId;
  final String currency;
}

/// `POST /quotations/:id/accept`: the new job, plus payment params or why payment could not start.
class AcceptQuotationResult {
  const AcceptQuotationResult({required this.job, this.payment, this.paymentError});

  factory AcceptQuotationResult.fromJson(JsonMap json) {
    final payment = asMapOrNull(json['payment']);
    return AcceptQuotationResult(
      job: JobModel.fromJson(asMap(json['job'])),
      payment: payment == null ? null : PaymentSheetParams.fromJson(payment),
      paymentError: asStringOrNull(json['paymentError']),
    );
  }

  final JobModel job;
  final PaymentSheetParams? payment;
  final String? paymentError;
}

class InvoiceModel {
  const InvoiceModel({required this.number, required this.url, this.issuedAt});

  factory InvoiceModel.fromJson(JsonMap json) =>
      InvoiceModel(number: asString(json['number']), url: asString(json['url']), issuedAt: asDate(json['issuedAt']));

  final String number;
  final String url;
  final DateTime? issuedAt;
}
