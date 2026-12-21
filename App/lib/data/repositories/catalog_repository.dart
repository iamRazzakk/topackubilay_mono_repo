import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../models/content_models.dart';
import '../models/service_category_model.dart';

class CatalogRepository {
  CatalogRepository(this._api);

  final ApiClient _api;

  Future<List<ServiceCategoryModel>> categories() =>
      _api.get(ApiEndpoints.serviceCategories, map: Mappers.list(ServiceCategoryModel.fromJson));

  Future<List<GrantModel>> grants({String? region}) =>
      _api.get(ApiEndpoints.grants, query: {'category': region}, map: Mappers.list(GrantModel.fromJson));

  /// terms / privacy / about
  Future<SiteContent> content(String type) =>
      _api.get(ApiEndpoints.siteContent(type), skipAuth: true, map: Mappers.object(SiteContent.fromJson));
}
