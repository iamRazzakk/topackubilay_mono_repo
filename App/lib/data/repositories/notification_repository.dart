import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../models/notification_model.dart';

class NotificationRepository {
  NotificationRepository(this._api);

  final ApiClient _api;

  Future<NotificationsPage> list({int page = 1}) =>
      _api.get(ApiEndpoints.notifications, query: {'page': page, 'limit': 10}, map: Mappers.object(NotificationsPage.fromJson));

  /// No [ids] → all.
  Future<void> markRead({List<String>? ids}) => _api.post(ApiEndpoints.notificationsRead, body: {'ids': ?ids}, map: Mappers.none);

  Future<void> delete(String id) => _api.delete(ApiEndpoints.notification(id), map: Mappers.none);

  Future<void> registerDevice(String token, String platform) =>
      _api.post(ApiEndpoints.devices, body: {'token': token, 'platform': platform}, map: Mappers.none);

  Future<void> removeDevice(String token) => _api.delete(ApiEndpoints.device(token), map: Mappers.none);
}
