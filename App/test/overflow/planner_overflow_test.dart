import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/core/services/photo_picker.dart';
import 'package:topackubilay/data/models/asset_model.dart';
import 'package:topackubilay/data/models/service_category_model.dart';
import 'package:topackubilay/data/repositories/asset_repository.dart';
import 'package:topackubilay/data/repositories/catalog_repository.dart';
import 'package:topackubilay/data/repositories/upload_repository.dart';
import 'package:topackubilay/features/planner/controllers/asset_form_controller.dart';
import 'package:topackubilay/features/planner/views/asset_form_view.dart';
import 'package:topackubilay/features/planner/controllers/planner_controller.dart';
import 'package:topackubilay/features/planner/views/planner_view.dart';
import 'package:topackubilay/features/planner/views/widgets/asset_sheet.dart';
import 'package:topackubilay/features/planner/views/widgets/planner_widgets.dart';

import '../features/home/lifecycle_support.dart';
import '../helpers/fixtures.dart';
import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

class _MockPhotoPicker extends Mock implements PhotoPicker {}

/// Assets with long names, categories, addresses and descriptions, every
/// urgency / kind, big offer counts. No images (network images can't load
/// in tests; the image strip has a fixed height anyway).
List<AssetModel> longAssets() => [
  for (final (index, name) in [longText, longWord, longName].indexed)
    AssetModel.fromJson({
      ...(loadFixtureMap('assets_page')['items'] as List).first
          as Map<String, dynamic>,
      'id': 'asset$index',
      'name': name,
      'category': {'id': 'c', 'name': index.isEven ? longText : longWord},
      'kind': index == 1 ? 'dispatch' : 'annual_recurring',
      'urgency': ['high', 'medium', 'low'][index],
      'status': ['open', 'in_progress', 'closed'][index],
      'images': <String>[],
      'address': index.isEven ? longText : longWord,
      'description': longText,
      'offersCount': 12345,
    }),
];

List<AssetOffer> longOffers() {
  final base =
      (loadFixture('asset_offers') as List).first as Map<String, dynamic>;
  final quotation = base['quotation'] as Map<String, dynamic>;
  return [
    for (final (index, status) in ['sent', 'accepted', 'declined'].indexed)
      AssetOffer.fromJson({
        ...base,
        'provider': {
          ...base['provider'] as Map<String, dynamic>,
          'name': index.isEven ? longName : longWord,
          'profession': index.isEven ? longText : longWord,
          'rating': {'average': 4.9, 'count': 99999},
        },
        'quotation': {
          ...quotation,
          'id': 'q$index',
          'title': index.isEven ? longText : longWord,
          'description': longText,
          'status': status,
          'laborHours': 12345.5,
          'hourlyRate': 123456.78,
          'laborTotal': 1234567890.12,
          'partsPrice': 123456789.12,
          'materialCost': 123456789.12,
          'subtotal': 1234567890.12,
          'vatAmount': 123456789.12,
          'total': 1234567890.12,
        },
      }),
  ];
}

void main() {
  late MockAssetRepository assets;
  late StreamController<JsonMap> quotationStream;

  setUpAll(registerFallbacks);

  setUp(() {
    assets = MockAssetRepository();
    final socket = withLifecycle(MockSocketService());
    quotationStream = StreamController<JsonMap>.broadcast();
    when(
      () => socket.onQuotationUpdated,
    ).thenAnswer((_) => quotationStream.stream);
    when(
      () => assets.list(page: any(named: 'page')),
    ).thenAnswer((_) async => pageOf(longAssets()));
    when(() => assets.offers(any())).thenAnswer((_) async => longOffers());
    Get.put<AssetRepository>(assets);
    Get.put<SocketService>(socket);
    Get.put<JobCheckout>(MockJobCheckout());
  });

  tearDown(() async {
    await quotationStream.close();
    Get.reset();
  });

  group('cards', () {
    overflowMatrix('TagChip and OffersBadge with long labels in a row', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        Builder(
          builder: (_) => Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      longWord,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const OffersBadge(count: 1234567),
                ],
              ),
              Wrap(
                children: [
                  TagChip(
                    label: longText,
                    color: Colors.red,
                    icon: Icons.circle,
                  ),
                  TagChip(label: longWord, color: Colors.blue),
                  TagChip(label: urgencyTagLabel('medium'), color: Colors.blue),
                  TagChip(label: assetKindLabel(false), color: Colors.blue),
                ],
              ),
            ],
          ),
        ),
        size: size,
        locale: locale,
        wrapInScaffold: true,
      );
      expectNoOverflow(tester);
    });
  });

  group('screens', () {
    overflowMatrix('PlannerView asset cards', (tester, size, locale) async {
      Get.put(PlannerController());
      await pumpForOverflow(
        tester,
        const PlannerView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      expect(find.text(longName), findsOneWidget);
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
      await tester.pump();
      expectNoOverflow(tester);
    });

    overflowMatrix('PlannerView empty state', (tester, size, locale) async {
      when(
        () => assets.list(page: any(named: 'page')),
      ).thenAnswer((_) async => pageOf(<AssetModel>[]));
      Get.put(PlannerController());
      await pumpForOverflow(
        tester,
        const PlannerView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
    });

    for (final index in [0, 1]) {
      overflowMatrix('AssetFormView (edit, long asset #$index)', (
        tester,
        size,
        locale,
      ) async {
        final catalog = MockCatalogRepository();
        when(() => catalog.categories()).thenAnswer(
          (_) async => [
            ServiceCategoryModel(id: 'c', name: longText),
            const ServiceCategoryModel(id: 'w', name: longWord),
          ],
        );
        Get.put<CatalogRepository>(catalog);
        Get.put<UploadRepository>(MockUploadRepository());
        Get.put<PhotoPicker>(_MockPhotoPicker());
        final asset = longAssets()[index];
        Get.routing.args = {'asset': asset};
        addTearDown(() => Get.routing.args = null);
        Get.put(AssetFormController());
        await pumpForOverflow(
          tester,
          const AssetFormView(),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester);
        expect(find.text(asset.name), findsWidgets);
        await tester.drag(
          find.byType(Scrollable).first,
          const Offset(0, -3000),
        );
        await tester.pump();
        expectNoOverflow(tester);
      }, withKeyboard: true);
    }

    overflowMatrix('AssetSheet with long details and offers', (
      tester,
      size,
      locale,
    ) async {
      final controller = Get.put(PlannerController());
      for (final asset in longAssets()) {
        controller.openAsset(asset);
        await pumpForOverflow(
          tester,
          Scaffold(body: AssetSheet(asset: asset)),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester, reason: asset.id);
        expect(find.byType(AssetSheet), findsOneWidget);
        for (var i = 0; i < 6; i++) {
          await tester.drag(
            find.byType(Scrollable).first,
            const Offset(0, -500),
          );
          await tester.pump();
          expectNoOverflow(tester, reason: asset.id);
        }
      }
    });
  });
}
