import '../../core/network/api_response.dart';
import 'common_models.dart';
import 'user_model.dart';

/// One priced service a technician offers.
class TechnicianService {
  const TechnicianService({required this.id, required this.name, required this.price, this.level = 'regular', this.categoryId});

  factory TechnicianService.fromJson(JsonMap json) => TechnicianService(
        id: asString(json['id']),
        name: asString(json['name']),
        price: asDouble(json['price']),
        level: asString(json['level'], 'regular'),
        categoryId: asStringOrNull(json['categoryId']),
      );

  final String id;
  final String name;
  final double price;

  /// regular / emergency
  final String level;
  final String? categoryId;

  bool get isEmergency => level == 'emergency';
}

/// `GET /technicians/me` → profile part.
class TechnicianProfile {
  const TechnicianProfile({
    this.vatNumber,
    this.cbeDocumentName,
    this.verificationStatus = 'pending',
    this.categories = const [],
    this.services = const [],
    this.openHour = '08:00',
    this.closeHour = '18:00',
    this.dispatchZoneKm = 30,
    this.routeOpportunitiesEnabled = true,
    this.latitude,
    this.longitude,
    this.payoutsEnabled = false,
    this.rating = const RatingSummary(),
    this.completedJobs = 0,
    this.rejectionReason,
  });

  factory TechnicianProfile.fromJson(JsonMap json) {
    final location = asMapOrNull(json['location']);
    final cbe = json['cbeDocument'];
    return TechnicianProfile(
      vatNumber: asStringOrNull(json['vatNumber']),
      cbeDocumentName: cbe is Map ? asStringOrNull(cbe['name']) : asStringOrNull(cbe),
      verificationStatus: asString(json['verificationStatus'], 'pending'),
      categories: asMapList(json['categories']).map(NamedRef.fromJson).toList(),
      services: asMapList(json['services']).map(TechnicianService.fromJson).toList(),
      openHour: asString(json['openHour'], '08:00'),
      closeHour: asString(json['closeHour'], '18:00'),
      dispatchZoneKm: asDouble(json['dispatchZoneKm'], 30),
      routeOpportunitiesEnabled: asBool(json['routeOpportunitiesEnabled'], true),
      latitude: asDoubleOrNull(location?['latitude']),
      longitude: asDoubleOrNull(location?['longitude']),
      payoutsEnabled: asBool(json['payoutsEnabled']),
      rating: RatingSummary.fromJson(json['rating']),
      completedJobs: asInt(json['completedJobs']),
      rejectionReason: asStringOrNull(json['rejectionReason']),
    );
  }

  final String? vatNumber;
  final String? cbeDocumentName;
  final String verificationStatus;
  final List<NamedRef> categories;
  final List<TechnicianService> services;
  final String openHour;
  final String closeHour;
  final double dispatchZoneKm;
  final bool routeOpportunitiesEnabled;
  final double? latitude;
  final double? longitude;
  final bool payoutsEnabled;
  final RatingSummary rating;
  final int completedJobs;
  final String? rejectionReason;
}

/// `GET /technicians/me`: `{ user, profile }`.
class TechnicianMe {
  const TechnicianMe({required this.user, required this.profile});

  factory TechnicianMe.fromJson(JsonMap json) => TechnicianMe(
        user: UserModel.fromJson(asMap(json['user'])),
        profile: TechnicianProfile.fromJson(asMap(json['profile'])),
      );

  final UserModel user;
  final TechnicianProfile profile;
}
