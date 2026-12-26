import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/photo_picker.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/data/models/presigned_upload_model.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/profile_repository.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';
import 'package:topackubilay/features/profile/controllers/edit_profile_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import 'test_support.dart';

class MockPhotoPicker extends Mock implements PhotoPicker {}

void main() {
  late MockProfileRepository profile;
  late MockUploadRepository uploads;
  late MockPhotoPicker picker;
  late MockSessionService session;
  final user = UserModel.fromJson(loadFixtureMap('profile_user'));
  final photo = XFile.fromData(Uint8List.fromList([1, 2, 3]), name: 'me.jpg', path: 'me.jpg');

  setUpAll(registerFallbacks);

  setUp(() {
    Get.testMode = true;
    profile = MockProfileRepository();
    uploads = MockUploadRepository();
    picker = MockPhotoPicker();
    session = withLifecycle(fakeSession(user: user));
    Get.put<ProfileRepository>(profile);
    Get.put<UploadRepository>(uploads);
    Get.put<PhotoPicker>(picker);
    Get.put<SessionService>(session);
  });

  tearDown(Get.reset);

  test('fields are prefilled from the session user', () {
    final c = EditProfileController()..onInit();
    expect(c.nameController.text, 'Claire Customer');
    expect(c.phoneController.text, '+32 470 11 22 33');
    expect(c.addressController.text, 'Grand-Place 1, Brussels');
    expect(c.bioController.text, user.bio ?? '');
  });

  test('validators', () {
    final c = EditProfileController();
    expect(c.validateFullName(''), isNotNull);
    expect(c.validateFullName('Claire'), isNull);
    expect(c.validatePhone('abc'), isNotNull);
    expect(c.validatePhone('+32 470 11 22 33'), isNull);
    expect(c.validateBio('a' * 501), 'Use at most 500 characters');
    expect(c.validateBio('a' * 500), isNull);
  });

  group('avatar', () {
    List<Widget> formFields(EditProfileController c) => [
          TextFormField(controller: c.nameController, validator: c.validateFullName),
        ];

    void stubUpload() => when(() => uploads.upload(
          purpose: any(named: 'purpose'),
          bytes: any(named: 'bytes'),
          fileName: any(named: 'fileName'),
        )).thenAnswer((_) async => const UploadedFile(key: 'avatars/me.jpg', name: 'me.jpg', contentType: 'image/jpeg'));

    test('picker cancelled → no preview, nothing uploaded', () async {
      when(() => picker.pick(fromCamera: any(named: 'fromCamera'))).thenAnswer((_) async => null);
      final c = EditProfileController();
      await c.changeAvatar(fromCamera: true);
      verify(() => picker.pick(fromCamera: true)).called(1);
      expect(c.pendingAvatar.value, isNull);
      verifyZeroInteractions(uploads);
    });

    test('picking only previews the photo: nothing uploaded or saved yet', () async {
      when(() => picker.pick(fromCamera: any(named: 'fromCamera'))).thenAnswer((_) async => photo);
      final c = EditProfileController();
      await c.changeAvatar(fromCamera: false);
      expect(c.pendingAvatar.value, [1, 2, 3]);
      verifyZeroInteractions(uploads);
      verifyZeroInteractions(profile);
      verifyNever(() => session.updateUser(any()));
    });

    testWidgets('Save uploads the picked photo and saves it with the profile', (tester) async {
      final updated = UserModel.fromJson({...loadFixtureMap('profile_user'), 'avatar': 'https://cdn/avatar.jpg'});
      when(() => picker.pick(fromCamera: any(named: 'fromCamera'))).thenAnswer((_) async => photo);
      stubUpload();
      when(() => profile.update(
            name: any(named: 'name'),
            phone: any(named: 'phone'),
            address: any(named: 'address'),
            bio: any(named: 'bio'),
            avatarKey: any(named: 'avatarKey'),
          )).thenAnswer((_) async => updated);
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = Get.put(EditProfileController());
      await pushFormHost(tester, c.formKey, fields: formFields(c), routeName: Routes.EDIT_PROFILE);
      await c.changeAvatar(fromCamera: false);
      await c.save();
      await pumpTransitions(tester);

      verify(() => uploads.upload(purpose: UploadPurpose.avatar, bytes: [1, 2, 3], fileName: 'me.jpg')).called(1);
      verify(() => profile.update(
            name: 'Claire Customer',
            phone: '+32 470 11 22 33',
            address: 'Grand-Place 1, Brussels',
            bio: user.bio ?? '',
            avatarKey: 'avatars/me.jpg',
          )).called(1);
      verify(() => session.updateUser(updated)).called(1);
      expect(c.pendingAvatar.value, isNull);
      expect(Get.currentRoute, Routes.MAIN);
      expect(find.text('Profile updated'), findsOneWidget);
      expect(c.isUploadingAvatar.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('upload ApiException on Save → message, profile not saved, preview kept', (tester) async {
      when(() => picker.pick(fromCamera: any(named: 'fromCamera'))).thenAnswer((_) async => photo);
      when(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName')))
          .thenThrow(const ApiException('File too large', statusCode: 413));
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = Get.put(EditProfileController());
      await pushFormHost(tester, c.formKey, fields: formFields(c), routeName: Routes.EDIT_PROFILE);
      await c.changeAvatar(fromCamera: false);
      await c.save();
      await pumpTransitions(tester);
      expect(find.text('File too large'), findsOneWidget);
      verifyZeroInteractions(profile);
      expect(c.pendingAvatar.value, isNotNull);
      expect(Get.currentRoute, Routes.EDIT_PROFILE);
      expect(c.isUploadingAvatar.value, isFalse);
      expect(c.isSaving.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('other upload failure on Save → generic upload message', (tester) async {
      when(() => picker.pick(fromCamera: any(named: 'fromCamera'))).thenAnswer((_) async => photo);
      when(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName')))
          .thenThrow(StateError('S3 PUT failed'));
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = Get.put(EditProfileController());
      await pushFormHost(tester, c.formKey, fields: formFields(c), routeName: Routes.EDIT_PROFILE);
      await c.changeAvatar(fromCamera: false);
      await c.save();
      await pumpTransitions(tester);
      expect(find.text('Could not upload the photo. Please try again.'), findsOneWidget);
      verifyZeroInteractions(profile);
      await settleSnackbars(tester);
    });
  });

  group('save', () {
    List<Widget> fields(EditProfileController c) => [
          TextFormField(controller: c.nameController, validator: c.validateFullName),
          TextFormField(controller: c.phoneController, validator: c.validatePhone),
          TextFormField(controller: c.bioController, validator: c.validateBio),
        ];

    testWidgets('invalid form → no request', (tester) async {
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = Get.put(EditProfileController());
      await pushFormHost(tester, c.formKey, fields: fields(c));
      c.nameController.text = '';
      await c.save();
      await tester.pump();
      expect(find.text('Full name is required'), findsOneWidget);
      verifyNever(() => profile.update(
          name: any(named: 'name'), phone: any(named: 'phone'), address: any(named: 'address'), bio: any(named: 'bio')));
    });

    testWidgets('valid → trimmed update, session updated, back + snackbar', (tester) async {
      final updated = UserModel.fromJson({...loadFixtureMap('profile_user'), 'name': 'Claire Dupont'});
      when(() => profile.update(
            name: any(named: 'name'),
            phone: any(named: 'phone'),
            address: any(named: 'address'),
            bio: any(named: 'bio'),
          )).thenAnswer((_) async => updated);
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = Get.put(EditProfileController());
      await pushFormHost(tester, c.formKey, fields: fields(c), routeName: Routes.EDIT_PROFILE);
      c.nameController.text = '  Claire Dupont ';
      c.bioController.text = ' Hello ';
      await c.save();
      await pumpTransitions(tester);

      verify(() => profile.update(
            name: 'Claire Dupont',
            phone: '+32 470 11 22 33',
            address: 'Grand-Place 1, Brussels',
            bio: 'Hello',
          )).called(1);
      verify(() => session.updateUser(updated)).called(1);
      expect(Get.currentRoute, Routes.MAIN);
      expect(find.text('Profile updated'), findsOneWidget);
      expect(c.isSaving.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('validation error → field errors kept, stays on page', (tester) async {
      when(() => profile.update(
            name: any(named: 'name'),
            phone: any(named: 'phone'),
            address: any(named: 'address'),
            bio: any(named: 'bio'),
          )).thenThrow(const ApiException('Validation failed', statusCode: 400, fieldErrors: {'phone': 'Invalid phone'}));
      await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
      final c = Get.put(EditProfileController());
      await pushFormHost(tester, c.formKey, fields: fields(c), routeName: Routes.EDIT_PROFILE);
      await c.save();
      await pumpTransitions(tester);
      expect(c.fieldErrors, {'phone': 'Invalid phone'});
      expect(find.text('Validation failed'), findsOneWidget);
      expect(Get.currentRoute, Routes.EDIT_PROFILE);
      verifyNever(() => session.updateUser(any()));
      await settleSnackbars(tester);
    });
  });
}
