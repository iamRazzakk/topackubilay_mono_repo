import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../../core/network/api_response.dart';
import '../models/earnings_models.dart';

class EarningsRepository {
  EarningsRepository(this._api);

  final ApiClient _api;

  Future<EarningsSummary> summary() => _api.get(ApiEndpoints.earningsSummary, map: Mappers.object(EarningsSummary.fromJson));

  Future<Paginated<PayoutModel>> payouts({int page = 1}) =>
      _api.get(ApiEndpoints.earningsPayouts, query: {'page': page, 'limit': 10}, map: Mappers.page(PayoutModel.fromJson));

  Future<void> withdraw() => _api.post(ApiEndpoints.earningsWithdraw, idempotencyKey: ApiClient.newIdempotencyKey(), map: Mappers.none);

  Future<ConnectStatus> connectStatus() => _api.get(ApiEndpoints.connectStatus, map: Mappers.object(ConnectStatus.fromJson));

  /// Stripe onboarding URL to open in the browser.
  Future<String> onboardingLink() =>
      _api.post(ApiEndpoints.connectOnboarding, map: (data) => asString(asMap(data)['url']));

  Future<String> dashboardLink() => _api.post(ApiEndpoints.connectDashboard, map: (data) => asString(asMap(data)['url']));
}
