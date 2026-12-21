import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_response.dart';
import '../models/asset_model.dart';

class AssetRepository {
  AssetRepository(this._api);

  final ApiClient _api;

  Future<Paginated<AssetModel>> list({int page = 1, String? status, String? kind}) => _api.get(
        ApiEndpoints.assets,
        query: {'page': page, 'limit': 10, 'status': status, 'kind': kind},
        map: Mappers.page(AssetModel.fromJson),
      );

  Future<AssetModel> get(String id) => _api.get(ApiEndpoints.asset(id), map: Mappers.object(AssetModel.fromJson));

  Future<AssetModel> create(AssetDraft draft) =>
      _api.post(ApiEndpoints.assets, body: draft.toJson(), map: Mappers.object(AssetModel.fromJson));

  Future<AssetModel> update(String id, AssetDraft draft) =>
      _api.patch(ApiEndpoints.asset(id), body: draft.toJson(), map: Mappers.object(AssetModel.fromJson));

  Future<void> delete(String id) => _api.delete(ApiEndpoints.asset(id), map: Mappers.none);

  Future<List<AssetOffer>> offers(String id) => _api.get(ApiEndpoints.assetOffers(id), map: Mappers.list(AssetOffer.fromJson));

  /// Technician: open assets near them.
  Future<Paginated<OpportunityModel>> opportunities({int page = 1, String kind = 'all'}) => _api.get(
        ApiEndpoints.opportunities,
        query: {'page': page, 'limit': 10, 'kind': kind},
        map: Mappers.page(OpportunityModel.fromJson),
      );
}
