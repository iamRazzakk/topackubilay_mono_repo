import '../../core/l10n/l10n.dart';
import '../../core/network/api_response.dart';

enum UserRole {
  customer,
  technician,
  employee,
  companyAdmin,
  admin;

  static UserRole fromJson(Object? value) => switch (value) {
        'technician' => UserRole.technician,
        'employee' => UserRole.employee,
        'company_admin' => UserRole.companyAdmin,
        'admin' => UserRole.admin,
        _ => UserRole.customer,
      };

  String get apiValue => switch (this) {
        UserRole.companyAdmin => 'company_admin',
        _ => name,
      };

  String get label => switch (this) {
        UserRole.customer => l10n.modelsRoleCustomer,
        UserRole.technician => l10n.modelsRoleTechnician,
        UserRole.employee => l10n.modelsRoleEmployee,
        UserRole.companyAdmin => l10n.modelsRoleCompanyAdmin,
        UserRole.admin => l10n.modelsRoleAdmin,
      };
}

enum UserStatus {
  active,
  blocked,
  pending,
  rejected;

  static UserStatus fromJson(Object? value) => UserStatus.values.firstWhere((status) => status.name == value, orElse: () => UserStatus.active);
}

class RatingSummary {
  const RatingSummary({this.average = 0, this.count = 0});

  factory RatingSummary.fromJson(Object? json) {
    final map = asMap(json);
    return RatingSummary(average: asDouble(map['average']), count: asInt(map['count']));
  }

  final double average;
  final int count;

  JsonMap toJson() => {'average': average, 'count': count};
}

/// `toPublicUser` from the backend (GET /profile, auth responses).
class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.status,
    this.phone,
    this.avatar,
    this.bio,
    this.address,
    this.companyId,
    this.companyName,
    this.skill,
    this.note,
    this.language = 'en',
    this.rating = const RatingSummary(),
    this.biometricEnabled = false,
    this.mustChangePassword = false,
    this.createdAt,
    this.raw = const {},
  });

  factory UserModel.fromJson(JsonMap json) => UserModel(
        id: asString(json['id']),
        name: asString(json['name']),
        email: asString(json['email']),
        role: UserRole.fromJson(json['role']),
        status: UserStatus.fromJson(json['status']),
        phone: asStringOrNull(json['phone']),
        avatar: asStringOrNull(json['avatar']),
        bio: asStringOrNull(json['bio']),
        address: asStringOrNull(json['address']),
        companyId: asStringOrNull(json['companyId']),
        companyName: asStringOrNull(json['companyName'] ?? asMap(json['company'])['name']),
        skill: asStringOrNull(json['skill']),
        note: asStringOrNull(json['note']),
        language: asString(json['language'], 'en'),
        rating: RatingSummary.fromJson(json['rating']),
        biometricEnabled: asBool(json['biometricEnabled']),
        mustChangePassword: asBool(json['mustChangePassword']),
        createdAt: asDate(json['createdAt']),
        raw: json,
      );

  final String id;
  final String name;
  final String email;
  final UserRole role;
  final UserStatus status;
  final String? phone;
  final String? avatar;
  final String? bio;
  final String? address;
  final String? companyId;
  final String? companyName;
  final String? skill;
  final String? note;
  final String language;
  final RatingSummary rating;
  final bool biometricEnabled;
  final bool mustChangePassword;
  final DateTime? createdAt;

  /// The JSON this model came from (stored as is so nothing is lost).
  final JsonMap raw;

  bool get isCustomer => role == UserRole.customer;
  bool get isTechnician => role == UserRole.technician;
  bool get isEmployee => role == UserRole.employee;
  bool get isActive => status == UserStatus.active;
  bool get isPendingTechnician => isTechnician && status != UserStatus.active;

  String get firstName => name.trim().split(RegExp(r'\s+')).first;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((part) => part.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    return (parts.first[0] + (parts.length > 1 ? parts.last[0] : '')).toUpperCase();
  }

  JsonMap toJson() => raw.isNotEmpty
      ? raw
      : {
          'id': id,
          'name': name,
          'email': email,
          'role': role.apiValue,
          'status': status.name,
          'phone': phone,
          'avatar': avatar,
          'bio': bio,
          'address': address,
          'companyId': companyId,
          'skill': skill,
          'language': language,
          'rating': rating.toJson(),
          'biometricEnabled': biometricEnabled,
          'mustChangePassword': mustChangePassword,
          'createdAt': createdAt?.toUtc().toIso8601String(),
        };
}

/// `{ token, refreshToken, user }` from login / register / refresh / change-password.
class AuthSession {
  const AuthSession({required this.token, required this.refreshToken, required this.user});

  factory AuthSession.fromJson(JsonMap json) => AuthSession(
        token: asString(json['token']),
        refreshToken: asString(json['refreshToken']),
        user: UserModel.fromJson(asMap(json['user'])),
      );

  final String token;
  final String refreshToken;
  final UserModel user;
}
