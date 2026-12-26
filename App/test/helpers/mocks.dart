import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/link_service.dart';
import 'package:topackubilay/core/services/payment_service.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/core/services/storage_service.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/artisan_repository.dart';
import 'package:topackubilay/data/repositories/asset_repository.dart';
import 'package:topackubilay/data/repositories/auth_repository.dart';
import 'package:topackubilay/data/repositories/catalog_repository.dart';
import 'package:topackubilay/data/repositories/chat_repository.dart';
import 'package:topackubilay/data/repositories/earnings_repository.dart';
import 'package:topackubilay/data/repositories/job_repository.dart';
import 'package:topackubilay/data/repositories/notification_repository.dart';
import 'package:topackubilay/data/repositories/profile_repository.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/data/repositories/subscription_repository.dart';
import 'package:topackubilay/data/repositories/technician_repository.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';

import 'fixtures.dart';

class MockStorageService extends Mock implements StorageService {}

class MockSocketService extends Mock implements SocketService {}

class MockSessionService extends Mock implements SessionService {}

class MockAuthRepository extends Mock implements AuthRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

class MockUploadRepository extends Mock implements UploadRepository {}

class MockTechnicianRepository extends Mock implements TechnicianRepository {}

class MockAssetRepository extends Mock implements AssetRepository {}

class MockArtisanRepository extends Mock implements ArtisanRepository {}

class MockCatalogRepository extends Mock implements CatalogRepository {}

class MockChatRepository extends Mock implements ChatRepository {}

class MockJobRepository extends Mock implements JobRepository {}

class MockReviewRepository extends Mock implements ReviewRepository {}

class MockNotificationRepository extends Mock
    implements NotificationRepository {}

class MockSubscriptionRepository extends Mock
    implements SubscriptionRepository {}

class MockEarningsRepository extends Mock implements EarningsRepository {}

class MockPaymentService extends Mock implements PaymentService {}

class MockLinkService extends Mock implements LinkService {}

class MockJobCheckout extends Mock implements JobCheckout {}

/// The user of an auth fixture (`auth_session_customer`, `..._employee`, ...).
UserModel userFromSession(String fixture) =>
    AuthSession.fromJson(loadFixtureMap(fixture)).user;

/// Parses a paginated fixture (`{ items, meta }`).
Paginated<T> pageFixture<T>(
  String name,
  T Function(Map<String, dynamic> json) fromJson,
) => Paginated.fromJson(loadFixtureMap(name), fromJson);

/// One page holding [items].
Paginated<T> pageOf<T>(List<T> items, {int page = 1, int totalPages = 1}) =>
    Paginated(
      items: items,
      page: page,
      limit: 10,
      total: items.length,
      totalPages: totalPages,
    );

bool _fallbacksRegistered = false;

/// Registers fallback values for `any()` on custom types. Call in `setUpAll`.
void registerFallbacks() {
  if (_fallbacksRegistered) return;
  _fallbacksRegistered = true;
  registerFallbackValue(
    AuthSession.fromJson(loadFixtureMap('auth_session_customer')),
  );
  registerFallbackValue(UserModel.fromJson(loadFixtureMap('profile_user')));
}

/// A [MockStorageService] that keeps tokens and prefs in memory like the
/// real one.
MockStorageService inMemoryStorage({
  String? accessToken,
  String? refreshToken,
  Map<String, dynamic>? user,
  bool languageSelected = true,
}) {
  final storage = MockStorageService();
  var access = accessToken;
  var refresh = refreshToken;
  var cachedUser = user;
  String? remembered;
  when(() => storage.accessToken).thenAnswer((_) => access);
  when(() => storage.refreshToken).thenAnswer((_) => refresh);
  when(() => storage.hasToken).thenAnswer((_) => (access ?? '').isNotEmpty);
  when(() => storage.user).thenAnswer((_) => cachedUser);
  when(() => storage.languageSelected).thenReturn(languageSelected);
  when(() => storage.languageCode).thenReturn('en');
  when(() => storage.rememberedEmail).thenAnswer((_) => remembered);
  when(() => storage.saveRememberedEmail(any())).thenAnswer(
    (invocation) async =>
        remembered = invocation.positionalArguments.first as String?,
  );
  when(
    () => storage.saveTokens(
      accessToken: any(named: 'accessToken'),
      refreshToken: any(named: 'refreshToken'),
    ),
  ).thenAnswer((invocation) async {
    access = invocation.namedArguments[#accessToken] as String;
    refresh = invocation.namedArguments[#refreshToken] as String;
  });
  when(() => storage.saveUser(any())).thenAnswer(
    (invocation) async => cachedUser =
        invocation.positionalArguments.first as Map<String, dynamic>,
  );
  when(() => storage.clearSession()).thenAnswer((_) async {
    access = null;
    refresh = null;
    cachedUser = null;
  });
  return storage;
}

/// A [MockSessionService] whose [SessionService.currentUser] is a real Rx.
MockSessionService fakeSession({UserModel? user}) {
  registerFallbacks();
  final session = MockSessionService();
  final current = Rxn<UserModel>(user);
  when(() => session.currentUser).thenReturn(current);
  when(() => session.role).thenAnswer((_) => current.value?.role);
  when(() => session.isLoggedIn).thenAnswer((_) => current.value != null);
  when(
    () => session.isTechnician,
  ).thenAnswer((_) => current.value?.isTechnician ?? false);
  when(
    () => session.isCustomer,
  ).thenAnswer((_) => current.value?.isCustomer ?? false);
  when(
    () => session.isEmployee,
  ).thenAnswer((_) => current.value?.isEmployee ?? false);
  when(() => session.isPendingTechnician).thenAnswer(
    (_) =>
        (current.value?.isTechnician ?? false) &&
        current.value?.status != UserStatus.active,
  );
  when(() => session.start(any())).thenAnswer(
    (invocation) async => current.value =
        (invocation.positionalArguments.first as AuthSession).user,
  );
  when(() => session.updateUser(any())).thenAnswer(
    (invocation) async =>
        current.value = invocation.positionalArguments.first as UserModel,
  );
  when(() => session.clear()).thenAnswer((_) async => current.value = null);
  when(() => session.resume()).thenReturn(null);
  return session;
}
