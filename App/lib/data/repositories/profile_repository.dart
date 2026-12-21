import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';
import '../models/user_model.dart';

class ProfileRepository {
  ProfileRepository(this._api);

  final ApiClient _api;

  Future<UserModel> fetch() => _api.get(ApiEndpoints.profile, map: Mappers.object(UserModel.fromJson));

  /// Only the given fields change. [avatarKey] null with [removeAvatar] clears the photo.
  Future<UserModel> update({
    String? name,
    String? phone,
    String? bio,
    String? address,
    String? language,
    bool? biometricEnabled,
    String? avatarKey,
    bool removeAvatar = false,
  }) =>
      _api.patch(
        ApiEndpoints.profile,
        body: {
          'name': ?name,
          'phone': ?phone,
          'bio': ?bio,
          'address': ?address,
          'language': ?language,
          'biometricEnabled': ?biometricEnabled,
          if (avatarKey != null || removeAvatar) 'avatarKey': avatarKey,
        },
        map: Mappers.object(UserModel.fromJson),
      );

  Future<void> deleteAccount() => _api.delete(ApiEndpoints.profile, map: Mappers.none);
}
