import '../../core/l10n/l10n.dart';
import '../../core/network/api_response.dart';
import 'common_models.dart';
import 'quotation_model.dart';

/// A customer asset in the planner (recurring inspection or dispatch request).
class AssetModel {
  const AssetModel({
    required this.id,
    required this.name,
    required this.kind,
    required this.urgency,
    required this.status,
    this.category,
    this.month,
    this.day,
    this.targetInspectionDate,
    this.recurrenceTag,
    this.description,
    this.images = const [],
    this.imageKeys = const [],
    this.address,
    this.offersCount = 0,
    this.createdAt,
  });

  factory AssetModel.fromJson(JsonMap json) => AssetModel(
        id: asString(json['id']),
        name: asString(json['name']),
        kind: asString(json['kind'], 'annual_recurring'),
        urgency: asString(json['urgency'], 'medium'),
        status: asString(json['status'], 'open'),
        category: json['category'] == null ? null : NamedRef.fromJson(json['category']),
        month: json['month'] == null ? null : asInt(json['month']),
        day: json['day'] == null ? null : asInt(json['day']),
        targetInspectionDate: asDate(json['targetInspectionDate']),
        recurrenceTag: asStringOrNull(json['recurrenceTag']),
        description: asStringOrNull(json['description']),
        images: asStringList(json['images']),
        imageKeys: asStringList(json['imageKeys']),
        address: asStringOrNull(json['address']),
        offersCount: asInt(json['offersCount']),
        createdAt: asDate(json['createdAt']),
      );

  final String id;
  final String name;

  /// annual_recurring / dispatch
  final String kind;

  /// low / medium / high
  final String urgency;

  /// open / in_progress / closed
  final String status;
  final NamedRef? category;
  final int? month;
  final int? day;
  final DateTime? targetInspectionDate;
  final String? recurrenceTag;
  final String? description;
  final List<String> images;
  final List<String> imageKeys;
  final String? address;
  final int offersCount;
  final DateTime? createdAt;

  bool get isDispatch => kind == 'dispatch';
  String get kindLabel => isDispatch ? l10n.modelsAssetDispatch : l10n.modelsAssetAnnualRecurring;
}

/// Body for create / update.
class AssetDraft {
  const AssetDraft({
    required this.name,
    required this.kind,
    required this.urgency,
    this.categoryId,
    this.month,
    this.day,
    this.description,
    this.imageKeys = const [],
    this.address,
    this.latitude,
    this.longitude,
  });

  final String name;
  final String kind;
  final String urgency;
  final String? categoryId;
  final int? month;
  final int? day;
  final String? description;
  final List<String> imageKeys;
  final String? address;
  final double? latitude;
  final double? longitude;

  JsonMap toJson() => {
        'name': name,
        'kind': kind,
        'urgency': urgency,
        'categoryId': categoryId,
        'month': month,
        'day': day,
        'description': description ?? '',
        'imageKeys': imageKeys,
        'address': address ?? '',
        if (latitude != null && longitude != null) ...{'latitude': latitude, 'longitude': longitude},
      };
}

/// `GET /assets/:id/offers` item: a provider's Devis on the asset.
class AssetOffer {
  const AssetOffer({required this.provider, required this.quotation, this.createdAt, this.providerRating = 0});

  factory AssetOffer.fromJson(JsonMap json) => AssetOffer(
        provider: PartyRef.fromJson(json['provider']),
        providerRating: asDouble(asMap(asMap(json['provider'])['rating'])['average']),
        quotation: QuotationModel.fromJson(asMap(json['quotation'])),
        createdAt: asDate(json['createdAt']),
      );

  final PartyRef provider;
  final QuotationModel quotation;
  final DateTime? createdAt;
  final double providerRating;
}

/// Technician home: an asset that needs a provider near the technician.
class OpportunityModel {
  const OpportunityModel({
    required this.id,
    required this.kind,
    required this.urgency,
    required this.title,
    required this.customer,
    this.category,
    this.description,
    this.targetInspectionDate,
    this.distanceKm,
    this.conversationId,
    this.images = const [],
    this.createdAt,
  });

  factory OpportunityModel.fromJson(JsonMap json) => OpportunityModel(
        id: asString(json['id']),
        kind: asString(json['kind'], 'annual_recurring'),
        urgency: asString(json['urgency'], 'medium'),
        title: asString(json['title']),
        customer: PartyRef.fromJson(json['customer']),
        category: asStringOrNull(json['category']),
        description: asStringOrNull(json['description']),
        targetInspectionDate: asDate(json['targetInspectionDate']),
        distanceKm: asDoubleOrNull(json['distanceKm']),
        conversationId: asStringOrNull(json['conversationId']),
        images: asStringList(json['images']),
        createdAt: asDate(json['createdAt']),
      );

  final String id;
  final String kind;
  final String urgency;
  final String title;
  final PartyRef customer;
  final String? category;
  final String? description;
  final DateTime? targetInspectionDate;
  final double? distanceKm;
  final String? conversationId;
  final List<String> images;
  final DateTime? createdAt;

  bool get isDispatch => kind == 'dispatch';
}
