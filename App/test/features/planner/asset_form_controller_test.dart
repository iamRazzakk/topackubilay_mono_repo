import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/photo_picker.dart';
import 'package:topackubilay/data/models/asset_model.dart';
import 'package:topackubilay/data/models/presigned_upload_model.dart';
import 'package:topackubilay/data/models/service_category_model.dart';
import 'package:topackubilay/data/repositories/asset_repository.dart';
import 'package:topackubilay/data/repositories/catalog_repository.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';
import 'package:topackubilay/features/planner/controllers/asset_form_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';

class MockPhotoPicker extends Mock implements PhotoPicker {}

XFile photo(String name) => XFile.fromData(Uint8List.fromList([1, 2, 3]), path: name, name: name, mimeType: 'image/jpeg');

/// MAIN + an ASSET_FORM page holding a minimal Form bound to the controller
/// (name field + month/day validators), so `save()` can validate and pop.
Future<void> pumpFormHarness(WidgetTester tester) async {
  Get.testMode = true;
  await tester.pumpWidget(GetMaterialApp(
    initialRoute: Routes.MAIN,
    getPages: [
      GetPage(name: Routes.MAIN, page: () => const Scaffold(body: Text('page:main'))),
      GetPage(
        name: Routes.ASSET_FORM,
        page: () {
          final c = Get.put(AssetFormController());
          return Scaffold(
            body: Form(
              key: c.formKey,
              child: Column(children: [
                TextFormField(controller: c.nameController, validator: c.validateName),
                FormField<int>(validator: (_) => c.validateMonth(c.month.value), builder: (_) => const SizedBox()),
                FormField<int>(validator: (_) => c.validateDay(c.day.value), builder: (_) => const SizedBox()),
              ]),
            ),
          );
        },
      ),
    ],
  ));
  await tester.pump();
}

Future<void> pumpTransitions(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> settleSnackbars(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 4));
  await tester.pumpAndSettle();
}

void main() {
  late MockAssetRepository assets;
  late MockCatalogRepository catalog;
  late MockUploadRepository uploads;
  late MockPhotoPicker picker;

  final assetJson = loadFixtureMap('asset');
  final categories = (loadFixture('service_categories') as List).cast<Map<String, dynamic>>().map(ServiceCategoryModel.fromJson).toList();
  const retired = ServiceCategoryModel(id: 'retired', name: 'Retired', isActive: false);
  AssetModel assetWith(Map<String, dynamic> overrides) => AssetModel.fromJson({...assetJson, ...overrides});
  final saved = AssetModel.fromJson(assetJson);

  setUpAll(() {
    registerFallbackValue(const AssetDraft(name: '', kind: '', urgency: ''));
  });

  setUp(() {
    Get.testMode = true;
    Get.routing.args = null;
    assets = MockAssetRepository();
    catalog = MockCatalogRepository();
    uploads = MockUploadRepository();
    picker = MockPhotoPicker();
    when(() => catalog.categories()).thenAnswer((_) async => [...categories, retired]);
    when(() => assets.create(any())).thenAnswer((_) async => saved);
    when(() => assets.update(any(), any())).thenAnswer((_) async => saved);
    when(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName')))
        .thenAnswer((invocation) async => UploadedFile(
              key: 'asset_image/${invocation.namedArguments[#fileName]}',
              name: invocation.namedArguments[#fileName] as String,
              contentType: 'image/jpeg',
            ));
    Get.put<AssetRepository>(assets);
    Get.put<CatalogRepository>(catalog);
    Get.put<UploadRepository>(uploads);
    Get.put<PhotoPicker>(picker);
  });

  tearDown(Get.reset);

  AssetFormController create() => Get.put(AssetFormController());

  /// Opens ASSET_FORM with [args]; returns the controller and the route's pop result.
  Future<(AssetFormController, Future<dynamic>)> openForm(WidgetTester tester, [Map<String, dynamic>? args]) async {
    await pumpFormHarness(tester);
    final popped = Get.toNamed(Routes.ASSET_FORM, arguments: args)!;
    await pumpTransitions(tester);
    return (Get.find<AssetFormController>(), popped);
  }

  group('setup', () {
    test('new asset: annual by default, active categories loaded', () async {
      final controller = create();
      expect(controller.categoriesState.isLoading, isTrue);
      await pumpEventQueue();

      expect(controller.isEditing, isFalse);
      expect(controller.kind.value, AssetFormController.kindAnnual);
      expect(controller.isAnnual, isTrue);
      expect(controller.urgency.value, 'medium');
      expect(controller.categoriesState.isSuccess, isTrue);
      expect(controller.categories.length, categories.length);
      expect(controller.categories.contains(retired), isFalse);
    });

    test('kind preset "dispatch" is applied; unknown kinds are ignored', () async {
      Get.routing.args = {'kind': 'dispatch'};
      expect(create().kind.value, AssetFormController.kindDispatch);
      Get.delete<AssetFormController>();

      Get.routing.args = {'kind': 'weird'};
      expect(create().kind.value, AssetFormController.kindAnnual);
    });

    test('categories error', () async {
      when(() => catalog.categories()).thenThrow(const ApiException('Catalog down'));
      final controller = create();
      await pumpEventQueue();

      expect(controller.categoriesState.isError, isTrue);
      expect(controller.categoriesState.errorMessage.value, 'Catalog down');
    });

    test('edit: fields are filled from the asset (kind preset ignored)', () async {
      final asset = assetWith({
        'imageKeys': ['k1', 'k2'],
        'images': ['u1', 'u2'],
        'address': 'Grand-Place 1',
      });
      Get.routing.args = {'asset': asset, 'kind': 'dispatch'};
      final controller = create();
      await pumpEventQueue();

      expect(controller.isEditing, isTrue);
      expect(controller.nameController.text, asset.name);
      expect(controller.descriptionController.text, asset.description);
      expect(controller.addressController.text, 'Grand-Place 1');
      expect(controller.categoryId.value, asset.category?.id);
      expect(controller.kind.value, AssetFormController.kindAnnual);
      expect(controller.month.value, 6);
      expect(controller.day.value, 15);
      expect(controller.urgency.value, 'high');
      expect(controller.existingKeys, ['k1', 'k2']);
      expect(controller.existingImages, ['u1', 'u2']);
      expect(controller.photoCount, 2);
    });

    test('edit: unknown urgency → medium; mismatched images → blank placeholders', () async {
      Get.routing.args = {
        'asset': assetWith({
          'urgency': 'urgent',
          'imageKeys': ['k1', 'k2'],
          'images': ['u1'],
        }),
      };
      final controller = create();

      expect(controller.urgency.value, 'medium');
      expect(controller.existingImages, ['', '']);
    });

    test('edit: an inactive category that the asset uses stays selectable', () async {
      Get.routing.args = {
        'asset': assetWith({
          'category': {'id': 'retired', 'name': 'Retired'},
        }),
      };
      final controller = create();
      await pumpEventQueue();

      expect(controller.categories.contains(retired), isTrue);
    });
  });

  group('validators and pickers', () {
    test('validators', () {
      final controller = create();

      expect(controller.validateName(''), 'Asset name is required');
      expect(controller.validateName('Boiler'), isNull);
      expect(controller.validateCategory(null), 'Choose a category');
      expect(controller.validateCategory(categories.first), isNull);
      expect(controller.validateMonth(null), 'Choose a month');
      expect(controller.validateDay(null), 'Choose a day');
      expect(controller.validateMonth(3), isNull);

      controller.setKind(AssetFormController.kindDispatch);
      expect(controller.validateMonth(null), isNull);
      expect(controller.validateDay(null), isNull);
    });

    test('setMonth clamps the day to the month length (29 Feb allowed)', () {
      final controller = create();
      expect(controller.daysInMonth, 31);

      controller.day.value = 31;
      controller.setMonth(4);
      expect(controller.daysInMonth, 30);
      expect(controller.day.value, isNull);

      controller.day.value = 29;
      controller.setMonth(2);
      expect(controller.daysInMonth, 29);
      expect(controller.day.value, 29);
    });

    test('addPhotos asks for the remaining slots and keeps at most that many', () async {
      Get.routing.args = {
        'asset': assetWith({
          'imageKeys': List.generate(8, (i) => 'k$i'),
          'images': List.generate(8, (i) => 'u$i'),
        }),
      };
      when(() => picker.pickMany(limit: any(named: 'limit'))).thenAnswer((_) async => [photo('a.jpg'), photo('b.jpg'), photo('c.jpg')]);
      final controller = create();

      await controller.addPhotos();

      verify(() => picker.pickMany(limit: 2)).called(1);
      expect(controller.newPhotos.map((p) => p.name), ['a.jpg', 'b.jpg']);
      expect(controller.photoCount, AssetFormController.maxPhotos);
    });

    testWidgets('addPhotos at the limit → info snackbar, picker not opened', (tester) async {
      final (controller, _) = await openForm(tester, {
        'asset': assetWith({
          'imageKeys': List.generate(10, (i) => 'k$i'),
          'images': List.generate(10, (i) => 'u$i'),
        }),
      });

      await controller.addPhotos();
      await pumpTransitions(tester);

      verifyZeroInteractions(picker);
      expect(find.text('You can add up to 10 photos.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    test('remove existing / new photos', () {
      Get.routing.args = {
        'asset': assetWith({
          'imageKeys': ['k1', 'k2'],
          'images': ['u1', 'u2'],
        }),
      };
      final controller = create();
      controller.newPhotos.addAll([photo('a.jpg'), photo('b.jpg')]);

      controller.removeExisting(0);
      controller.removeNew(1);

      expect(controller.existingKeys, ['k2']);
      expect(controller.existingImages, ['u2']);
      expect(controller.newPhotos.map((p) => p.name), ['a.jpg']);
    });
  });

  group('save', () {
    testWidgets('create: uploads new photos, sends the draft, pops with true', (tester) async {
      final (controller, popped) = await openForm(tester);
      controller.nameController.text = '  Boiler  ';
      controller.descriptionController.text = ' Yearly service ';
      controller.addressController.text = 'Rue Neuve 2';
      controller.categoryId.value = categories.first.id;
      controller.setMonth(3);
      controller.day.value = 10;
      controller.urgency.value = 'high';
      controller.newPhotos.addAll([photo('a.jpg'), photo('b.jpg')]);

      await controller.save();
      await pumpTransitions(tester);

      verify(() => uploads.upload(purpose: UploadPurpose.assetImage, bytes: [1, 2, 3], fileName: 'a.jpg')).called(1);
      verify(() => uploads.upload(purpose: UploadPurpose.assetImage, bytes: [1, 2, 3], fileName: 'b.jpg')).called(1);
      final draft = verify(() => assets.create(captureAny())).captured.single as AssetDraft;
      expect(draft.name, 'Boiler');
      expect(draft.description, 'Yearly service');
      expect(draft.address, 'Rue Neuve 2');
      expect(draft.kind, AssetFormController.kindAnnual);
      expect(draft.urgency, 'high');
      expect(draft.categoryId, categories.first.id);
      expect(draft.month, 3);
      expect(draft.day, 10);
      expect(draft.imageKeys, ['asset_image/a.jpg', 'asset_image/b.jpg']);
      verifyNever(() => assets.update(any(), any()));
      expect(await popped, isTrue);
      expect(Get.currentRoute, Routes.MAIN);
      expect(find.text('Asset added. Providers near you can now send offers.'), findsOneWidget);
      expect(controller.isSaving.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('dispatch requests send no month/day', (tester) async {
      final (controller, popped) = await openForm(tester, {'kind': 'dispatch'});
      controller.nameController.text = 'Leak under sink';
      controller.month.value = 5;
      controller.day.value = 5;

      await controller.save();
      await pumpTransitions(tester);

      final draft = verify(() => assets.create(captureAny())).captured.single as AssetDraft;
      expect(draft.kind, AssetFormController.kindDispatch);
      expect(draft.month, isNull);
      expect(draft.day, isNull);
      expect(draft.imageKeys, isEmpty);
      verifyZeroInteractions(uploads);
      expect(await popped, isTrue);
      await settleSnackbars(tester);
    });

    testWidgets('update: keeps existing keys, appends uploads, calls update with the id', (tester) async {
      final asset = assetWith({
        'imageKeys': ['k1', 'k2'],
        'images': ['u1', 'u2'],
      });
      final (controller, popped) = await openForm(tester, {'asset': asset});
      controller.removeExisting(0);
      controller.newPhotos.add(photo('new.jpg'));

      await controller.save();
      await pumpTransitions(tester);

      final captured = verify(() => assets.update(captureAny(), captureAny())).captured;
      expect(captured[0], asset.id);
      final draft = captured[1] as AssetDraft;
      expect(draft.name, asset.name);
      expect(draft.imageKeys, ['k2', 'asset_image/new.jpg']);
      expect(draft.month, 6);
      expect(draft.day, 15);
      verifyNever(() => assets.create(any()));
      expect(await popped, isTrue);
      expect(find.text('Asset updated.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('invalid form → nothing is sent', (tester) async {
      final (controller, _) = await openForm(tester);

      await controller.save();
      await tester.pump();

      expect(find.text('Asset name is required'), findsOneWidget);
      verifyZeroInteractions(uploads);
      verifyNever(() => assets.create(any()));
      expect(Get.currentRoute, Routes.ASSET_FORM);
    });

    testWidgets('annual without month/day is invalid', (tester) async {
      final (controller, _) = await openForm(tester);
      controller.nameController.text = 'Boiler';

      await controller.save();
      await tester.pump();

      verifyNever(() => assets.create(any()));
      expect(controller.isSaving.value, isFalse);
    });

    testWidgets('server validation errors are mapped to fields and shown', (tester) async {
      when(() => assets.create(any())).thenThrow(const ApiException(
        'Validation failed',
        statusCode: 422,
        fieldErrors: {'name': 'Name is too long', 'address': 'Address not found', 'kind': 'ignored'},
      ));
      final (controller, _) = await openForm(tester, {'kind': 'dispatch'});
      controller.nameController.text = 'X';

      await controller.save();
      await pumpTransitions(tester);

      expect(controller.serverErrors, {'name': 'Name is too long', 'address': 'Address not found'});
      expect(find.text('Validation failed'), findsOneWidget);
      expect(Get.currentRoute, Routes.ASSET_FORM);
      expect(controller.isSaving.value, isFalse);
      await settleSnackbars(tester);
    });

    testWidgets('upload failure → error snackbar, asset not created', (tester) async {
      when(() => uploads.upload(purpose: any(named: 'purpose'), bytes: any(named: 'bytes'), fileName: any(named: 'fileName')))
          .thenThrow(const ApiException('Upload failed', statusCode: 413));
      final (controller, _) = await openForm(tester, {'kind': 'dispatch'});
      controller.nameController.text = 'Leak';
      controller.newPhotos.add(photo('big.jpg'));

      await controller.save();
      await pumpTransitions(tester);

      verifyNever(() => assets.create(any()));
      expect(find.text('Upload failed'), findsOneWidget);
      expect(Get.currentRoute, Routes.ASSET_FORM);
      await settleSnackbars(tester);
    });

    testWidgets('server errors are cleared on the next save', (tester) async {
      final (controller, popped) = await openForm(tester, {'kind': 'dispatch'});
      controller.nameController.text = 'Leak';
      controller.serverErrors['name'] = 'old error';

      await controller.save();
      await pumpTransitions(tester);

      expect(controller.serverErrors, isEmpty);
      expect(await popped, isTrue);
      await settleSnackbars(tester);
    });
  });
}
