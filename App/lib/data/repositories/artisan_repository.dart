import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_response.dart';
import '../models/artisan_models.dart';

class ArtisanRepository {
  ArtisanRepository(this._api);

  final ApiClient _api;

  Future<Paginated<ArtisanModel>> list({int page = 1, int limit = 10, String? categoryId, String? type, double? lat, double? lng}) =>
      _api.get(
        ApiEndpoints.artisans,
        query: {'page': page, 'limit': limit, 'categoryId': categoryId, 'type': type, 'lat': lat, 'lng': lng},
        map: Mappers.page(ArtisanModel.fromJson),
      );

  Future<ArtisanDetail> detail(String type, String id) =>
      _api.get(ApiEndpoints.artisan(type, id), map: Mappers.object(ArtisanDetail.fromJson));

  Future<Paginated<ArtisanProject>> projects(String type, String id, {int page = 1}) => _api.get(
        ApiEndpoints.artisanProjects(type, id),
        query: {'page': page, 'limit': 10},
        map: Mappers.page(ArtisanProject.fromJson),
      );
}
