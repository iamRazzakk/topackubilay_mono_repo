import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/flows/job_checkout.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/network/api_response.dart';
import 'package:topackubilay/core/services/payment_service.dart';
import 'package:topackubilay/core/services/socket_service.dart';
import 'package:topackubilay/data/models/asset_model.dart';
import 'package:topackubilay/data/models/job_model.dart';
import 'package:topackubilay/data/repositories/asset_repository.dart';
import 'package:topackubilay/features/planner/controllers/planner_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import '../home/lifecycle_support.dart';

void main() {
  late MockAssetRepository assets;
  late MockSocketService socket;
  late MockJobCheckout checkout;
  late StreamController<JsonMap> quotationStream;

  final assetPage = pageFixture('assets_page', AssetModel.fromJson);
  final asset = assetPage.items.first;
  final offersJson = (loadFixture('asset_offers') as List).cast<Map<String, dynamic>>();
  final offers = offersJson.map(AssetOffer.fromJson).toList();
  final offer = offers.first;
  final job = JobModel.fromJson(loadFixtureMap('job_awaiting_payment'));

  setUp(() {
    Get.testMode = true;
    assets = MockAssetRepository();
    socket = withLifecycle(MockSocketService());
    checkout = MockJobCheckout();
    quotationStream = StreamController<JsonMap>.broadcast();
    when(() => socket.onQuotationUpdated).thenAnswer((_) => quotationStream.stream);
    when(() => assets.list(page: any(named: 'page'))).thenAnswer((_) async => assetPage);
    when(() => assets.offers(any())).thenAnswer((_) async => offers);
    Get.put<AssetRepository>(assets);
    Get.put<SocketService>(socket);
    Get.put<JobCheckout>(checkout);
  });

  tearDown(() async {
    await quotationStream.close();
    Get.reset();
  });

  PlannerController create() => Get.put(PlannerController());

  Future<PlannerController> openHarness(WidgetTester tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MAIN);
    final controller = create();
    await tester.pump();
    return controller;
  }

  /// Opens a placeholder bottom sheet like the asset sheet.
  Future<void> showSheet(WidgetTester tester) async {
    Get.bottomSheet(const SizedBox(height: 200, child: Text('asset sheet')));
    await pumpTransitions(tester);
    expect(Get.isBottomSheetOpen, isTrue);
  }

  group('assets', () {
    test('loads page 1 on start', () async {
      final controller = create();
      await pumpEventQueue();

      expect(controller.assets.state.isSuccess, isTrue);
      expect(controller.assets.items.single.id, asset.id);
      verify(() => assets.list(page: 1)).called(1);
    });

    test('empty', () async {
      when(() => assets.list(page: any(named: 'page'))).thenAnswer((_) async => pageOf(<AssetModel>[]));
      final controller = create();
      await pumpEventQueue();

      expect(controller.assets.state.isEmpty, isTrue);
    });

    test('error', () async {
      when(() => assets.list(page: any(named: 'page'))).thenThrow(const ApiException('Planner down', statusCode: 500));
      final controller = create();
      await pumpEventQueue();

      expect(controller.assets.state.isError, isTrue);
      expect(controller.assets.state.errorMessage.value, 'Planner down');
    });

    test('loadMore requests page 2', () async {
      when(() => assets.list(page: any(named: 'page'))).thenAnswer(
          (invocation) async => pageOf([asset], page: invocation.namedArguments[#page] as int, totalPages: 2));
      final controller = create();
      await pumpEventQueue();

      await controller.assets.loadMore();

      verify(() => assets.list(page: 2)).called(1);
      expect(controller.assets.items.length, 2);
    });

    test('quotation.updated refreshes the list and the open sheet offers', () async {
      final controller = create();
      await pumpEventQueue();
      controller.openAsset(asset);
      await pumpEventQueue();
      clearInteractions(assets);

      quotationStream.add({'quotationId': 'q'});
      await pumpEventQueue();

      verify(() => assets.list(page: 1)).called(1);
      verify(() => assets.offers(asset.id)).called(1);

      controller.closeAsset();
      quotationStream.add({'quotationId': 'q'});
      await pumpEventQueue();
      verify(() => assets.list(page: 1)).called(1);
      verifyNever(() => assets.offers(any()));
    });
  });

  group('offers', () {
    test('openAsset loads the offers of that asset', () async {
      final controller = create();
      await pumpEventQueue();

      controller.openAsset(asset);
      expect(controller.offersState.isLoading, isTrue);
      await pumpEventQueue();

      expect(controller.offersState.isSuccess, isTrue);
      expect(controller.offers.length, offers.length);
      verify(() => assets.offers(asset.id)).called(1);
    });

    test('no offers → empty', () async {
      when(() => assets.offers(any())).thenAnswer((_) async => []);
      final controller = create();
      controller.openAsset(asset);
      await pumpEventQueue();

      expect(controller.offersState.isEmpty, isTrue);
      expect(controller.offers, isEmpty);
    });

    test('offers error', () async {
      when(() => assets.offers(any())).thenThrow(const ApiException('Offers unavailable'));
      final controller = create();
      controller.openAsset(asset);
      await pumpEventQueue();

      expect(controller.offersState.isError, isTrue);
      expect(controller.offersState.errorMessage.value, 'Offers unavailable');
    });

    test('offers of a sheet that was closed meanwhile are not shown', () async {
      final completer = Completer<List<AssetOffer>>();
      when(() => assets.offers(any())).thenAnswer((_) => completer.future);
      final controller = create();
      controller.openAsset(asset);
      controller.closeAsset();
      completer.complete(offers);
      await pumpEventQueue();

      expect(controller.offers, isEmpty);
    });
  });

  group('acceptAndPay', () {
    testWidgets('paid → sheet closed, success snackbar, list refreshed', (tester) async {
      final controller = await openHarness(tester);
      when(() => checkout.acceptAndPay(any()))
          .thenAnswer((_) async => CheckoutResult(job: JobModel.fromJson(loadFixtureMap('job_escrow_funded')), payment: const PaymentResult(PaymentOutcome.completed)));
      await showSheet(tester);
      clearInteractions(assets);

      final future = controller.acceptAndPay(offer);
      expect(controller.acceptingQuotationId.value, offer.quotation.id);
      await future;
      await pumpTransitions(tester);

      verify(() => checkout.acceptAndPay(offer.quotation.id)).called(1);
      expect(Get.isBottomSheetOpen, isFalse);
      expect(find.text('asset sheet'), findsNothing);
      verify(() => assets.list(page: 1)).called(1);
      expect(find.text('Offer accepted and paid. The money is held in escrow until you validate the work.'), findsOneWidget);
      expect(controller.acceptingQuotationId.value, isNull);
      await settleSnackbars(tester);
    });

    testWidgets('cancelled payment → info snackbar', (tester) async {
      final controller = await openHarness(tester);
      when(() => checkout.acceptAndPay(any()))
          .thenAnswer((_) async => CheckoutResult(job: job, payment: const PaymentResult(PaymentOutcome.cancelled)));

      await controller.acceptAndPay(offer);
      await pumpTransitions(tester);

      expect(find.text('Offer accepted. Payment was cancelled; you can pay later from Activity.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('failed payment → error snackbar with the reason', (tester) async {
      final controller = await openHarness(tester);
      when(() => checkout.acceptAndPay(any())).thenAnswer(
          (_) async => CheckoutResult(job: job, payment: const PaymentResult(PaymentOutcome.failed, 'Payment could not be started.')));

      await controller.acceptAndPay(offer);
      await pumpTransitions(tester);

      expect(find.text('Payment could not be started.'), findsOneWidget);
      expect(find.text('Payment failed'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('failed payment without a reason → default message', (tester) async {
      final controller = await openHarness(tester);
      when(() => checkout.acceptAndPay(any()))
          .thenAnswer((_) async => CheckoutResult(job: job, payment: const PaymentResult(PaymentOutcome.failed)));

      await controller.acceptAndPay(offer);
      await pumpTransitions(tester);

      expect(find.text('Payment failed. You can retry from Activity.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('accept rejected → server message, nothing refreshed', (tester) async {
      final controller = await openHarness(tester);
      when(() => checkout.acceptAndPay(any())).thenThrow(const ApiException('This quotation is no longer available', statusCode: 409));
      clearInteractions(assets);

      await controller.acceptAndPay(offer);
      await pumpTransitions(tester);

      expect(find.text('This quotation is no longer available'), findsOneWidget);
      verifyNever(() => assets.list(page: any(named: 'page')));
      expect(controller.acceptingQuotationId.value, isNull);
      await settleSnackbars(tester);
    });

    test('ignored while another offer is being accepted', () async {
      final controller = create();
      controller.acceptingQuotationId.value = 'other';

      await controller.acceptAndPay(offer);

      verifyZeroInteractions(checkout);
    });
  });

  group('chat', () {
    testWidgets('opens the linked conversation', (tester) async {
      final controller = await openHarness(tester);

      controller.chat(offer);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.CHAT_CONVERSATION);
      expect(Get.arguments, {'conversationId': offer.quotation.conversationId, 'title': offer.provider.name});
    });

    testWidgets('no conversation → info snackbar', (tester) async {
      final controller = await openHarness(tester);
      final json = {...offersJson.first, 'quotation': {...(offersJson.first['quotation'] as Map)}..remove('conversationId')};
      final noChat = AssetOffer.fromJson(json);

      controller.chat(noChat);
      await pumpTransitions(tester);

      expect(Get.currentRoute, Routes.MAIN);
      expect(find.text('No conversation is linked to this offer.'), findsOneWidget);
      await settleSnackbars(tester);
    });
  });

  group('add / edit', () {
    testWidgets('addAsset → ASSET_FORM; refreshes when saved', (tester) async {
      final controller = await openHarness(tester);
      clearInteractions(assets);

      final future = controller.addAsset();
      await pumpTransitions(tester);
      expect(Get.currentRoute, Routes.ASSET_FORM);
      expect(Get.arguments, isNull);
      Get.back(result: true);
      await pumpTransitions(tester);
      await future;

      verify(() => assets.list(page: 1)).called(1);
    });

    testWidgets('addAsset cancelled → no refresh', (tester) async {
      final controller = await openHarness(tester);
      clearInteractions(assets);

      final future = controller.addAsset();
      await pumpTransitions(tester);
      Get.back();
      await pumpTransitions(tester);
      await future;

      verifyNever(() => assets.list(page: any(named: 'page')));
    });

    testWidgets('edit closes the sheet, opens ASSET_FORM with the asset, refreshes when saved', (tester) async {
      final controller = await openHarness(tester);
      await showSheet(tester);
      clearInteractions(assets);

      final future = controller.edit(asset);
      await pumpTransitions(tester);
      expect(Get.isBottomSheetOpen, isFalse);
      expect(Get.currentRoute, Routes.ASSET_FORM);
      expect((Get.arguments as Map)['asset'], same(asset));
      Get.back(result: true);
      await pumpTransitions(tester);
      await future;

      expect(Get.currentRoute, Routes.MAIN);
      verify(() => assets.list(page: 1)).called(1);
    });
  });

  group('delete', () {
    testWidgets('confirmed → deleted, sheet closed, removed from the list', (tester) async {
      final controller = await openHarness(tester);
      when(() => assets.delete(asset.id)).thenAnswer((_) async {});
      await showSheet(tester);

      final future = controller.delete(asset);
      await pumpTransitions(tester);
      expect(find.text('Delete asset?'), findsOneWidget);
      await tester.tap(find.text('Delete'));
      await pumpTransitions(tester);
      await future;
      await pumpTransitions(tester);

      verify(() => assets.delete(asset.id)).called(1);
      expect(Get.isBottomSheetOpen, isFalse);
      expect(controller.assets.items, isEmpty);
      expect(controller.assets.state.isEmpty, isTrue);
      expect(controller.isDeleting.value, isFalse);
      expect(find.text('Asset deleted.'), findsOneWidget);
      await settleSnackbars(tester);
    });

    testWidgets('cancelled → nothing deleted', (tester) async {
      final controller = await openHarness(tester);

      final future = controller.delete(asset);
      await pumpTransitions(tester);
      await tester.tap(find.text('Cancel'));
      await pumpTransitions(tester);
      await future;

      verifyNever(() => assets.delete(any()));
      expect(controller.assets.items.length, 1);
    });

    testWidgets('server error → error snackbar, asset kept', (tester) async {
      final controller = await openHarness(tester);
      when(() => assets.delete(any())).thenThrow(const ApiException('Asset has an active job', statusCode: 409));

      final future = controller.delete(asset);
      await pumpTransitions(tester);
      await tester.tap(find.text('Delete'));
      await pumpTransitions(tester);
      await future;
      await pumpTransitions(tester);

      expect(find.text('Asset has an active job'), findsOneWidget);
      expect(controller.assets.items.length, 1);
      expect(controller.isDeleting.value, isFalse);
      await settleSnackbars(tester);
    });
  });
}
