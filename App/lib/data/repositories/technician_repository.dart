import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../models/technician_profile_model.dart';

class TechnicianRepository {
  TechnicianRepository(this._api);

  final ApiClient _api;

  Future<TechnicianMe> me() => _api.get(ApiEndpoints.technicianMe, map: Mappers.object(TechnicianMe.fromJson));

  Future<void> updateOperations({
    String? openHour,
    String? closeHour,
    double? dispatchZoneKm,
    bool? routeOpportunitiesEnabled,
    double? latitude,
    double? longitude,
  }) =>
      _api.patch(
        ApiEndpoints.technicianOperations,
        body: {
          'openHour': ?openHour,
          'closeHour': ?closeHour,
          'dispatchZoneKm': ?dispatchZoneKm,
          'routeOpportunitiesEnabled': ?routeOpportunitiesEnabled,
          if (latitude != null && longitude != null) ...{'latitude': latitude, 'longitude': longitude},
        },
        map: Mappers.none,
      );

  Future<void> setCategories(List<String> categoryIds) =>
      _api.put(ApiEndpoints.technicianCategories, body: {'categoryIds': categoryIds}, map: Mappers.none);

  Future<void> addService({required String name, required double price, String level = 'regular', String? categoryId}) => _api.post(
        ApiEndpoints.technicianServices,
        body: {'name': name, 'price': price, 'level': level, 'categoryId': ?categoryId},
        map: Mappers.none,
      );

  Future<void> updateService(String id, {String? name, double? price, String? level}) => _api.patch(
        ApiEndpoints.technicianService(id),
        body: {'name': ?name, 'price': ?price, 'level': ?level},
        map: Mappers.none,
      );

  Future<void> removeService(String id) => _api.delete(ApiEndpoints.technicianService(id), map: Mappers.none);

  Future<void> updateVerification({String? vatNumber, String? cbeDocumentKey, String? cbeDocumentName}) => _api.patch(
        ApiEndpoints.technicianVerification,
        body: {'vatNumber': ?vatNumber, 'cbeDocumentKey': ?cbeDocumentKey, 'cbeDocumentName': ?cbeDocumentName},
        map: Mappers.none,
      );
}
