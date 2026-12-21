import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../models/subscription_models.dart';

class SubscriptionRepository {
  SubscriptionRepository(this._api);

  final ApiClient _api;

  Future<List<SubscriptionPackage>> packages() =>
      _api.get(ApiEndpoints.subscriptionPackages, map: Mappers.list(SubscriptionPackage.fromJson));

  Future<MySubscription> mine() => _api.get(ApiEndpoints.subscriptionMe, map: Mappers.object(MySubscription.fromJson));

  Future<SubscriptionCheckout> checkout(String packageId) => _api.post(
        ApiEndpoints.subscriptionCheckout,
        body: {'packageId': packageId},
        map: Mappers.object(SubscriptionCheckout.fromJson),
      );

  Future<void> cancel() => _api.post(ApiEndpoints.subscriptionCancel, map: Mappers.none);
}
