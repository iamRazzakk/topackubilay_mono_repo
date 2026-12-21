import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart' show XFile;
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/data/models/presigned_upload_model.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';
import 'package:topackubilay/features/auth/controllers/register_controller.dart';
import 'package:topackubilay/features/auth/views/choose_role_view.dart';
import 'package:topackubilay/features/auth/views/register_view.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

/// A picked file held in memory.
final class _MemoryFile extends PlatformFile {
  _MemoryFile(this.name, this.bytes);

  @override
  final String name;
  final Uint8List bytes;

  @override
  Uri get uri => Uri.parse('memory:///$name');

  @override
  XFile get xFile => XFile.fromData(bytes, name: name);

  @override
  int? lengthSync() => bytes.length;

  @override
  Future<int?> length() async => bytes.length;

  @override
  Future<Uint8List> readAsBytes() async => bytes;

  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(bytes);
}

/// Returns [files] from every pick.
class _FakeFilePicker extends FilePickerPlatform {
  List<PlatformFile> files = const [];
  List<String>? lastExtensions;

  @override
  Future<List<PlatformFile>> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    lastExtensions = allowedExtensions;
    return files;
  }
}

void main() {
  late MockAuthRepository auth;
  late MockSessionService session;
  late MockStorageService storage;
  late MockUploadRepository uploads;
  late MockTechnicianRepository technicians;
  late _FakeFilePicker picker;
  late RegisterController controller;

  final customerSession = AuthSession.fromJson(loadFixtureMap('auth_session_customer'));
  final technicianSession = AuthSession.fromJson(loadFixtureMap('auth_session_technician_pending'));

  setUpAll(() {
    registerFallbacks();
    registerFallbackValue(UserRole.customer);
  });
  tearDown(Get.reset);

  Finder field(int index) => find.byType(TextFormField).at(index);

  void stubRegister(AuthSession result) => when(() => auth.register(
        role: any(named: 'role'),
        name: any(named: 'name'),
        email: any(named: 'email'),
        password: any(named: 'password'),
        phone: any(named: 'phone'),
        language: any(named: 'language'),
        vatNumber: any(named: 'vatNumber'),
      )).thenAnswer((_) async => result);

  void verifyNoRegister() => verifyNever(() => auth.register(
        role: any(named: 'role'),
        name: any(named: 'name'),
        email: any(named: 'email'),
        password: any(named: 'password'),
        phone: any(named: 'phone'),
        language: any(named: 'language'),
        vatNumber: any(named: 'vatNumber'),
      ));

  RegisterController create() {
    auth = MockAuthRepository();
    session = fakeSession();
    storage = inMemoryStorage();
    uploads = MockUploadRepository();
    technicians = MockTechnicianRepository();
    picker = _FakeFilePicker();
    FilePickerPlatform.instance = picker;
    return controller = Get.put(RegisterController(auth, session, storage, uploads, technicians));
  }

  /// Opens the real sign-up form for [role].
  Future<void> open(WidgetTester tester, UserRole role) async {
    phoneScreen(tester);
    await pumpRouterHarness(tester, initialRoute: Routes.LOGIN);
    create().chooseRole(role);
    Get.to(() => const RegisterView());
    await pumpTransitions(tester);
  }

  Future<void> tapCreate(WidgetTester tester) async {
    await tester.ensureVisible(find.text('Create An Account'));
    await tester.tap(find.text('Create An Account'));
    await pumpTransitions(tester);
  }

  Future<void> fillCustomer(WidgetTester tester) async {
    await tester.enterText(field(0), ' claire@example.com ');
    await tester.enterText(field(1), ' Claire Customer ');
    await tester.enterText(field(2), 'secret123');
    await tester.enterText(field(3), 'secret123');
  }

  Future<void> fillTechnician(WidgetTester tester) async {
    await tester.enterText(field(0), 'tom@company.be');
    await tester.enterText(field(1), 'Tom Technician');
    await tester.enterText(field(2), ' BE0123456789 ');
    await tester.enterText(field(3), 'secret123');
    await tester.enterText(field(4), 'secret123');
  }

  group('choose role', () {
    testWidgets('defaults to customer; tapping a card selects the role; Continue → register', (tester) async {
      phoneScreen(tester);
      await pumpRouterHarness(tester, initialRoute: Routes.LOGIN);
      create();
      expect(controller.role.value, UserRole.customer);
      Get.to(() => const ChooseRoleView());
      await pumpTransitions(tester);

      await tester.tap(find.text('Technician'));
      await tester.pump();
      expect(controller.role.value, UserRole.technician);
      expect(controller.isTechnician, isTrue);

      await tester.tap(find.text('Customer'));
      await tester.pump();
      expect(controller.role.value, UserRole.customer);

      await tester.ensureVisible(find.text('Continue'));
      await tester.tap(find.text('Continue'));
      await pumpTransitions(tester);
      expect(Get.currentRoute, Routes.REGISTER);
    });
  });

  group('customer', () {
    testWidgets('empty form → validation errors, no request', (tester) async {
      await open(tester, UserRole.customer);

      await tapCreate(tester);

      expect(find.text('Email is required'), findsOneWidget);
      expect(find.text('Full name is required'), findsOneWidget);
      expect(find.text('Password is required'), findsOneWidget);
      expect(find.text('Confirm your password'), findsOneWidget);
      expect(controller.cbeMissing.value, isFalse);
      verifyNoRegister();
    });

    testWidgets('mismatched passwords → error', (tester) async {
      await open(tester, UserRole.customer);
      await fillCustomer(tester);
      await tester.enterText(field(3), 'different1');

      await tapCreate(tester);

      expect(find.text('Passwords do not match'), findsOneWidget);
      verifyNoRegister();
    });

    testWidgets('register → session started → main (no VAT, no upload)', (tester) async {
      await open(tester, UserRole.customer);
      stubRegister(customerSession);
      await fillCustomer(tester);

      await tapCreate(tester);

      verify(() => auth.register(
            role: UserRole.customer,
            name: 'Claire Customer',
            email: 'claire@example.com',
            password: 'secret123',
            language: 'en',
            vatNumber: null,
          )).called(1);
      verify(() => session.start(customerSession)).called(1);
      verifyZeroInteractions(uploads);
      verifyZeroInteractions(technicians);
      expect(Get.currentRoute, Routes.MAIN);
    });

    testWidgets('server field errors are shown under the fields', (tester) async {
      await open(tester, UserRole.customer);
      when(() => auth.register(
            role: any(named: 'role'),
            name: any(named: 'name'),
            email: any(named: 'email'),
            password: any(named: 'password'),
            phone: any(named: 'phone'),
            language: any(named: 'language'),
            vatNumber: any(named: 'vatNumber'),
          )).thenThrow(ApiException.fromBody({
        'message': 'Validation failed',
        'errors': [
          {'field': 'email', 'message': 'Email already registered'},
        ],
      }, statusCode: 409));
      await fillCustomer(tester);

      await tapCreate(tester);

      expect(controller.fieldErrors, {'email': 'Email already registered'});
      expect(find.text('Email already registered'), findsOneWidget);
      expect(find.text('Validation failed'), findsNothing);
      expect(controller.isLoading.value, isFalse);
      verifyNever(() => session.start(any()));
    });

    testWidgets('other server error → snackbar', (tester) async {
      await open(tester, UserRole.customer);
      when(() => auth.register(
            role: any(named: 'role'),
            name: any(named: 'name'),
            email: any(named: 'email'),
            password: any(named: 'password'),
            phone: any(named: 'phone'),
            language: any(named: 'language'),
            vatNumber: any(named: 'vatNumber'),
          )).thenThrow(ApiException.fromBody({'message': 'Registration is closed'}, statusCode: 403));
      await fillCustomer(tester);

      await tapCreate(tester);

      expect(find.text('Registration is closed'), findsOneWidget);
      expect(Get.currentRoute, isNot(Routes.MAIN));
      await settleSnackbars(tester);
    });
  });

  testWidgets('can retry after a network error', (tester) async {
    await open(tester, UserRole.customer);
    when(() => auth.register(
          role: any(named: 'role'),
          name: any(named: 'name'),
          email: any(named: 'email'),
          password: any(named: 'password'),
          phone: any(named: 'phone'),
          language: any(named: 'language'),
          vatNumber: any(named: 'vatNumber'),
        )).thenThrow(const ApiException('No internet', isNetwork: true));
    await fillCustomer(tester);
    await controller.register();
    await pumpTransitions(tester);

    stubRegister(customerSession);
    await controller.register();
    await pumpTransitions(tester);

    expect(Get.currentRoute, Routes.MAIN);
    await settleSnackbars(tester);
  });

  group('technician', () {
    testWidgets('without the CBE document → cbeMissing, no request', (tester) async {
      await open(tester, UserRole.technician);
      expect(find.text('Corporate VAT'), findsOneWidget);
      await fillTechnician(tester);

      await tapCreate(tester);

      expect(controller.cbeMissing.value, isTrue);
      expect(find.text('The CBE document is required'), findsOneWidget);
      verifyNoRegister();
    });

    testWidgets('invalid VAT → validation error', (tester) async {
      await open(tester, UserRole.technician);
      await fillTechnician(tester);
      await tester.enterText(field(2), '123');

      await tapCreate(tester);

      expect(find.text('Enter a valid VAT number, e.g. BE0123456789'), findsOneWidget);
      verifyNoRegister();
    });

    testWidgets('picking the CBE clears the error; register uploads it → pending approval', (tester) async {
      await open(tester, UserRole.technician);
      stubRegister(technicianSession);
      when(() => uploads.upload(
            purpose: any(named: 'purpose'),
            bytes: any(named: 'bytes'),
            fileName: any(named: 'fileName'),
            contentType: any(named: 'contentType'),
          )).thenAnswer((_) async => const UploadedFile(key: 'cbe/key.pdf', name: 'cbe.pdf', contentType: 'application/pdf'));
      when(() => technicians.updateVerification(
            vatNumber: any(named: 'vatNumber'),
            cbeDocumentKey: any(named: 'cbeDocumentKey'),
            cbeDocumentName: any(named: 'cbeDocumentName'),
          )).thenAnswer((_) async {});
      await fillTechnician(tester);
      await tapCreate(tester);
      expect(controller.cbeMissing.value, isTrue);

      picker.files = [_MemoryFile('cbe.pdf', Uint8List.fromList([1, 2, 3]))];
      await tester.ensureVisible(find.text('The CBE document is required'));
      await tester.tap(find.byIcon(Icons.upload_file_rounded));
      await tester.pump();
      expect(picker.lastExtensions, ['pdf', 'jpg', 'jpeg', 'png']);
      expect(controller.cbeFileName.value, 'cbe.pdf');
      expect(controller.cbeMissing.value, isFalse);
      expect(find.text('cbe.pdf'), findsOneWidget);
      expect(find.text('The CBE document is required'), findsNothing);

      await tapCreate(tester);

      verify(() => auth.register(
            role: UserRole.technician,
            name: 'Tom Technician',
            email: 'tom@company.be',
            password: 'secret123',
            language: 'en',
            vatNumber: 'BE0123456789',
          )).called(1);
      verify(() => session.start(technicianSession)).called(1);
      verify(() => uploads.upload(purpose: UploadPurpose.cbeDocument, bytes: [1, 2, 3], fileName: 'cbe.pdf')).called(1);
      verify(() => technicians.updateVerification(cbeDocumentKey: 'cbe/key.pdf', cbeDocumentName: 'cbe.pdf')).called(1);
      expect(Get.currentRoute, Routes.PENDING_APPROVAL);
    });

    testWidgets('upload failure: account still created, error shown, pending approval', (tester) async {
      await open(tester, UserRole.technician);
      stubRegister(technicianSession);
      when(() => uploads.upload(
            purpose: any(named: 'purpose'),
            bytes: any(named: 'bytes'),
            fileName: any(named: 'fileName'),
            contentType: any(named: 'contentType'),
          )).thenThrow(const ApiException('Upload failed', statusCode: 500));
      picker.files = [_MemoryFile('cbe.png', Uint8List.fromList([9]))];
      await controller.pickCbe();
      await fillTechnician(tester);

      await tapCreate(tester);

      verify(() => session.start(technicianSession)).called(1);
      verifyZeroInteractions(technicians);
      expect(Get.currentRoute, Routes.PENDING_APPROVAL);
      expect(find.text('Account created, but the CBE document could not be uploaded: Upload failed'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('a file over 10 MB is refused', (tester) async {
      await open(tester, UserRole.technician);
      picker.files = [_MemoryFile('big.pdf', Uint8List(10 * 1024 * 1024 + 1))];

      await controller.pickCbe();
      await pumpTransitions(tester);

      expect(controller.cbeFileName.value, isNull);
      expect(find.text('The file is too large (max 10 MB).'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('cancelled pick changes nothing', (tester) async {
      await open(tester, UserRole.technician);
      picker.files = const [];

      await controller.pickCbe();

      expect(controller.cbeFileName.value, isNull);
    });
  });
}

/// Phone-sized surface (the design size). The test font (Ahem) draws every
/// glyph as a full em square, about twice as wide as the app font, so text is
/// scaled down to keep the auth rows from overflowing.
void phoneScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = 0.5;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
}
