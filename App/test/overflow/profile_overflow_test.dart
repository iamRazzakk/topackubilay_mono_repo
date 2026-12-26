import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/core/services/link_service.dart';
import 'package:topackubilay/core/services/photo_picker.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/core/services/storage_service.dart';
import 'package:topackubilay/data/models/content_models.dart';
import 'package:topackubilay/data/models/review_models.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/auth_repository.dart';
import 'package:topackubilay/data/repositories/catalog_repository.dart';
import 'package:topackubilay/data/repositories/profile_repository.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';
import 'package:topackubilay/features/profile/controllers/appeal_status_controller.dart';
import 'package:topackubilay/features/profile/controllers/delete_account_controller.dart';
import 'package:topackubilay/features/profile/controllers/edit_profile_controller.dart';
import 'package:topackubilay/features/profile/controllers/my_rating_controller.dart';
import 'package:topackubilay/features/profile/controllers/password_controller.dart';
import 'package:topackubilay/features/profile/controllers/privacy_controller.dart';
import 'package:topackubilay/features/profile/controllers/profile_controller.dart';
import 'package:topackubilay/features/profile/controllers/subsidy_controller.dart';
import 'package:topackubilay/features/profile/views/appeal_status_view.dart';
import 'package:topackubilay/features/profile/views/delete_account_view.dart';
import 'package:topackubilay/features/profile/views/edit_profile_view.dart';
import 'package:topackubilay/features/profile/views/my_rating_view.dart';
import 'package:topackubilay/features/profile/views/password_manage_view.dart';
import 'package:topackubilay/features/profile/views/privacy_policies_view.dart';
import 'package:topackubilay/features/profile/views/profile_view.dart';
import 'package:topackubilay/features/profile/views/regional_subsidy_view.dart';
import 'package:topackubilay/features/profile/views/widgets/profile_widgets.dart';

import '../features/home/lifecycle_support.dart';
import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

class _MockPhotoPicker extends Mock implements PhotoPicker {}

/// A user of [role] with a long name, email, phone, address and big rating.
UserModel longUser(String role) => UserModel.fromJson({
  ...loadFixtureMap('profile_user'),
  'role': role,
  'status': 'active',
  'name': longName,
  'firstName': longWord,
  'email': '$longWord@$longWord.example.com',
  'phone': '+32 470 11 22 33 44 55 66 77 88 99',
  'address': longText,
  'rating': {'average': 4.5, 'count': 1234567},
});

/// Scrolls the first scrollable all the way down, asserting on the way.
Future<void> scrollAndCheck(WidgetTester tester) async {
  final scrollable = find.byType(Scrollable);
  if (scrollable.evaluate().isEmpty) return;
  for (var i = 0; i < 4; i++) {
    await tester.drag(scrollable.first, const Offset(0, -800));
    await tester.pump();
    expectNoOverflow(tester);
  }
}

void main() {
  setUpAll(registerFallbacks);
  setUp(() => Get.testMode = true);
  tearDown(Get.reset);

  group('cards', () {
    overflowMatrix('ProfileCard + StatusChip + SectionTitle with long text', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        Column(
          children: [
            SectionTitle(longText),
            ProfileCard(
              child: Wrap(
                children: [
                  StatusChip(label: longText, color: Colors.green),
                  StatusChip(label: longWord, color: Colors.red),
                ],
              ),
            ),
          ],
        ),
        size: size,
        locale: locale,
        wrapInScaffold: true,
      );
      expectNoOverflow(tester);
    });
  });

  group('ProfileView', () {
    for (final role in ['customer', 'technician', 'employee']) {
      overflowMatrix('$role menu with a long name and email', (
        tester,
        size,
        locale,
      ) async {
        Get.put<SessionService>(
          withLifecycle(fakeSession(user: longUser(role))),
        );
        Get.put<ProfileRepository>(MockProfileRepository());
        Get.put<AuthRepository>(MockAuthRepository());
        Get.put(ProfileController());
        await pumpForOverflow(
          tester,
          const ProfileView(),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester);
        expect(find.text(longName), findsOneWidget);
        await scrollAndCheck(tester);
      });
    }
  });

  overflowMatrix('EditProfileView', (tester, size, locale) async {
    Get.put<SessionService>(
      withLifecycle(fakeSession(user: longUser('customer'))),
    );
    Get.put<ProfileRepository>(MockProfileRepository());
    Get.put<UploadRepository>(MockUploadRepository());
    Get.put<PhotoPicker>(_MockPhotoPicker());
    Get.put(EditProfileController());
    await pumpForOverflow(
      tester,
      const EditProfileView(),
      size: size,
      locale: locale,
    );
    expectNoOverflow(tester);
    await scrollAndCheck(tester);
  }, withKeyboard: true);

  overflowMatrix('PasswordManageView', (tester, size, locale) async {
    Get.put<SessionService>(
      withLifecycle(fakeSession(user: longUser('customer'))),
    );
    Get.put<AuthRepository>(MockAuthRepository());
    Get.put<StorageService>(withLifecycle(inMemoryStorage()));
    Get.put(PasswordController());
    await pumpForOverflow(
      tester,
      const PasswordManageView(),
      size: size,
      locale: locale,
    );
    expectNoOverflow(tester);
    await scrollAndCheck(tester);
  }, withKeyboard: true);

  overflowMatrix('DeleteAccountView', (tester, size, locale) async {
    Get.put<SessionService>(
      withLifecycle(fakeSession(user: longUser('customer'))),
    );
    Get.put<ProfileRepository>(MockProfileRepository());
    Get.put(DeleteAccountController());
    await pumpForOverflow(
      tester,
      const DeleteAccountView(),
      size: size,
      locale: locale,
    );
    expectNoOverflow(tester);
    await scrollAndCheck(tester);
  }, withKeyboard: true);

  overflowMatrix('PrivacyPoliciesView', (tester, size, locale) async {
    final catalog = MockCatalogRepository();
    when(() => catalog.content('privacy')).thenAnswer(
      (_) async => SiteContent(
        content: '<p>$longText $longWord</p>',
        updatedAt: DateTime(2026, 12, 12),
      ),
    );
    Get.put<CatalogRepository>(catalog);
    Get.put(PrivacyController());
    await pumpForOverflow(
      tester,
      const PrivacyPoliciesView(),
      size: size,
      locale: locale,
    );
    expectNoOverflow(tester);
    await scrollAndCheck(tester);
  });

  overflowMatrix('AppealStatusView with long appeals', (
    tester,
    size,
    locale,
  ) async {
    final reviews = MockReviewRepository();
    final appeal = AppealModel.fromJson({
      ...loadFixtureMap('appeal'),
      'code': 'APP-$longWord',
      'category': 'policy_violation',
      'description': longText,
      'status': 'review_removed',
      'review': {'code': 'RV-$longWord', 'rating': 3, 'text': longText},
    });
    when(
      () => reviews.myAppeals(page: any(named: 'page')),
    ).thenAnswer((_) async => pageOf([appeal, appeal]));
    Get.put<ReviewRepository>(reviews);
    Get.put(AppealStatusController());
    await pumpForOverflow(
      tester,
      const AppealStatusView(),
      size: size,
      locale: locale,
    );
    expectNoOverflow(tester);
    expect(find.text(longText), findsWidgets);
    await scrollAndCheck(tester);
  });

  overflowMatrix('MyRatingView with long reviews', (
    tester,
    size,
    locale,
  ) async {
    final reviews = MockReviewRepository();
    ReviewModel review(Map<String, dynamic>? appeal) => ReviewModel.fromJson({
      ...(loadFixtureMap('my_reviews_page')['items'] as List).first
          as Map<String, dynamic>,
      'code': 'RV-$longWord',
      'text': longText,
      'author': {'id': 'x', 'name': longName},
      'appeal': appeal,
    });
    when(() => reviews.mine(page: any(named: 'page'))).thenAnswer(
      (_) async => pageOf([
        review(null),
        review({
          'id': 'b',
          'code': 'APP-1',
          'status': 'some_very_long_unknown_appeal_status_value',
          'category': 'spam',
        }),
        review({
          'id': 'a',
          'code': 'APP-$longWord',
          'status': 'dismissed',
          'category': 'policy_violation',
        }),
      ]),
    );
    Get.put<ReviewRepository>(reviews);
    Get.put<SessionService>(
      withLifecycle(fakeSession(user: longUser('technician'))),
    );
    Get.put(MyRatingController());
    await pumpForOverflow(
      tester,
      const MyRatingView(),
      size: size,
      locale: locale,
    );
    expectNoOverflow(tester);
    expect(find.text(longName), findsWidgets);
    await scrollAndCheck(tester);
  });

  overflowMatrix('RegionalSubsidyView with long grants', (
    tester,
    size,
    locale,
  ) async {
    final catalog = MockCatalogRepository();
    final links = withLifecycle(MockLinkService());
    final grant = (loadFixture('grants') as List).first as Map<String, dynamic>;
    when(() => catalog.grants(region: any(named: 'region'))).thenAnswer(
      (_) async => [
        for (final title in [longText, longWord])
          GrantModel.fromJson({
            ...grant,
            'title': title,
            'subtitle': longText,
            'amount': 123456789.99,
          }),
      ],
    );
    Get.put<CatalogRepository>(catalog);
    Get.put<LinkService>(links);
    Get.put(SubsidyController());
    await pumpForOverflow(
      tester,
      const RegionalSubsidyView(),
      size: size,
      locale: locale,
    );
    expectNoOverflow(tester);
    expect(find.text(longText), findsWidgets);
    await scrollAndCheck(tester);
  });
}
