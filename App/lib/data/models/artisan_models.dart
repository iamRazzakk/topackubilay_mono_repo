import '../../core/l10n/l10n.dart';
import '../../core/network/api_response.dart';
import 'common_models.dart';
import 'technician_profile_model.dart';
import 'user_model.dart';

/// Artisans directory item (technician or company).
class ArtisanModel {
  const ArtisanModel({
    required this.id,
    required this.type,
    required this.name,
    this.categories = const [],
    this.rating = const RatingSummary(),
    this.priceFrom,
    this.avatar,
    this.isVerified = false,
    this.completedJobs = 0,
    this.distanceKm,
  });

  factory ArtisanModel.fromJson(JsonMap json) => ArtisanModel(
        id: asString(json['id']),
        type: asString(json['type'], 'technician'),
        name: asString(json['name']),
        categories: asMapList(json['categories']).map(NamedRef.fromJson).toList(),
        rating: RatingSummary.fromJson(json['rating']),
        priceFrom: asDoubleOrNull(json['priceFrom']),
        avatar: asStringOrNull(json['avatar'] ?? json['logo']),
        isVerified: asBool(json['isVerified']),
        completedJobs: asInt(json['completedJobs'] ?? json['projectsCompleted']),
        distanceKm: asDoubleOrNull(json['distanceKm']),
      );

  final String id;

  /// technician / company
  final String type;
  final String name;
  final List<NamedRef> categories;
  final RatingSummary rating;
  final double? priceFrom;
  final String? avatar;
  final bool isVerified;
  final int completedJobs;
  final double? distanceKm;

  String get categoryLabel => categories.isEmpty ? (type == 'company' ? l10n.modelsArtisanCompany : l10n.modelsRoleTechnician) : categories.first.name;
}

/// `GET /artisans/:type/:id`.
class ArtisanDetail {
  const ArtisanDetail({
    required this.id,
    required this.type,
    required this.name,
    this.email,
    this.phone,
    this.bio,
    this.avatar,
    this.category,
    this.categories = const [],
    this.rating = const RatingSummary(),
    this.priceFrom,
    this.isVerified = false,
    this.openHour,
    this.closeHour,
    this.dispatchZoneKm,
    this.inQueue = 0,
    this.projectsCompleted = 0,
    this.distanceKm,
    this.services = const [],
  });

  factory ArtisanDetail.fromJson(JsonMap json) => ArtisanDetail(
        id: asString(json['id']),
        type: asString(json['type'], 'technician'),
        name: asString(json['name']),
        email: asStringOrNull(json['email']),
        phone: asStringOrNull(json['phone']),
        bio: asStringOrNull(json['bio'] ?? json['description']),
        avatar: asStringOrNull(json['avatar'] ?? json['logo']),
        category: asStringOrNull(json['category']),
        categories: asMapList(json['categories']).map(NamedRef.fromJson).toList(),
        rating: RatingSummary.fromJson(json['rating']),
        priceFrom: asDoubleOrNull(json['priceFrom']),
        isVerified: asBool(json['isVerified']),
        openHour: asStringOrNull(json['openHour']),
        closeHour: asStringOrNull(json['closeHour']),
        dispatchZoneKm: asDoubleOrNull(json['dispatchZoneKm']),
        inQueue: asInt(json['inQueue']),
        projectsCompleted: asInt(json['projectsCompleted'] ?? json['completedJobs']),
        distanceKm: asDoubleOrNull(json['distanceKm']),
        services: asMapList(json['services']).map(TechnicianService.fromJson).toList(),
      );

  final String id;
  final String type;
  final String name;
  final String? email;
  final String? phone;
  final String? bio;
  final String? avatar;
  final String? category;
  final List<NamedRef> categories;
  final RatingSummary rating;
  final double? priceFrom;
  final bool isVerified;
  final String? openHour;
  final String? closeHour;
  final double? dispatchZoneKm;
  final int inQueue;
  final int projectsCompleted;
  final double? distanceKm;
  final List<TechnicianService> services;
}

/// Completed project in an artisan's portfolio.
class ArtisanProject {
  const ArtisanProject({
    required this.id,
    required this.title,
    this.description,
    this.startedAt,
    this.completedAt,
    this.status,
    this.photos = const [],
    this.rating,
    this.review,
  });

  factory ArtisanProject.fromJson(JsonMap json) => ArtisanProject(
        id: asString(json['id']),
        title: asString(json['title']),
        description: asStringOrNull(json['description']),
        startedAt: asDate(json['startedAt']),
        completedAt: asDate(json['completedAt']),
        status: asStringOrNull(json['status']),
        photos: asStringList(json['photos']),
        rating: asDoubleOrNull(json['rating']),
        review: asStringOrNull(json['review']),
      );

  final String id;
  final String title;
  final String? description;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final String? status;
  final List<String> photos;
  final double? rating;
  final String? review;
}
