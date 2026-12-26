import '../../core/l10n/l10n.dart';
import '../../core/network/api_response.dart';
import 'common_models.dart';

/// A Devis (quotation). Amounts in euros.
class QuotationModel {
  const QuotationModel({
    required this.id,
    required this.title,
    required this.status,
    required this.total,
    this.description,
    this.laborHours = 0,
    this.hourlyRate = 0,
    this.laborTotal = 0,
    this.partsPrice = 0,
    this.materialCost = 0,
    this.vatRate = 21,
    this.subtotal = 0,
    this.vatAmount = 0,
    this.currency = 'EUR',
    this.conversationId,
    this.assetId,
    this.customerId,
    this.jobId,
    this.provider,
    this.createdAt,
  });

  factory QuotationModel.fromJson(JsonMap json) => QuotationModel(
        id: asString(json['id']),
        title: asString(json['title'], 'Quotation'),
        status: asString(json['status'], 'sent'),
        total: asDouble(json['total']),
        description: asStringOrNull(json['description']),
        laborHours: asDouble(json['laborHours']),
        hourlyRate: asDouble(json['hourlyRate']),
        laborTotal: asDouble(json['laborTotal']),
        partsPrice: asDouble(json['partsPrice']),
        materialCost: asDouble(json['materialCost']),
        vatRate: asDouble(json['vatRate'], 21),
        subtotal: asDouble(json['subtotal']),
        vatAmount: asDouble(json['vatAmount']),
        currency: asString(json['currency'], 'EUR'),
        conversationId: asStringOrNull(json['conversationId']),
        assetId: asStringOrNull(json['assetId']),
        customerId: asStringOrNull(json['customerId']),
        jobId: asStringOrNull(json['jobId']),
        provider: json['provider'] == null ? null : PartyRef.fromJson(json['provider']),
        createdAt: asDate(json['createdAt']),
      );

  final String id;
  final String title;

  /// sent / accepted / declined / withdrawn
  final String status;
  final double total;
  final String? description;
  final double laborHours;
  final double hourlyRate;
  final double laborTotal;
  final double partsPrice;
  final double materialCost;
  final double vatRate;
  final double subtotal;
  final double vatAmount;
  final String currency;
  final String? conversationId;
  final String? assetId;
  final String? customerId;
  final String? jobId;
  final PartyRef? provider;
  final DateTime? createdAt;

  bool get isOpen => status == 'sent';
  bool get isAccepted => status == 'accepted';

  String get statusLabel => switch (status) {
        'sent' => l10n.modelsQuotationAwaitingDecision,
        'accepted' => l10n.modelsQuotationAccepted,
        'declined' => l10n.modelsQuotationDeclined,
        'withdrawn' => l10n.modelsQuotationWithdrawn,
        _ => status,
      };
}

/// Body of `POST /conversations/:id/quotations`.
class QuotationDraft {
  const QuotationDraft({
    required this.laborHours,
    required this.hourlyRate,
    required this.vatRate,
    this.title,
    this.description,
    this.partsPrice = 0,
    this.materialCost = 0,
  });

  final String? title;
  final String? description;
  final double laborHours;
  final double hourlyRate;
  final double partsPrice;
  final double materialCost;

  /// 6 or 21.
  final int vatRate;

  double get laborTotal => laborHours * hourlyRate;
  double get subtotal => laborTotal + partsPrice + materialCost;
  double get vatAmount => subtotal * vatRate / 100;
  double get total => subtotal + vatAmount;

  JsonMap toJson() => {
        if (title != null && title!.isNotEmpty) 'title': title,
        if (description != null && description!.isNotEmpty) 'description': description,
        'laborHours': laborHours,
        'hourlyRate': hourlyRate,
        'partsPrice': partsPrice,
        'materialCost': materialCost,
        'vatRate': vatRate,
      };
}
