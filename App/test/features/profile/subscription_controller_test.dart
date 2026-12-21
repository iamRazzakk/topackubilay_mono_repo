import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/payment_service.dart';
import 'package:topackubilay/data/models/subscription_models.dart';
import 'package:topackubilay/data/repositories/subscription_repository.dart';
import 'package:topackubilay/features/profile/controllers/subscription_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import 'test_support.dart';

void main() {
  late MockSubscriptionRepository subscriptions;
  late MockPaymentService payments;
  final packages = (loadFixture('subscription_packages') as List).map((e) => SubscriptionPackage.fromJson((e as Map).cast())).toList();
  final free = packages.first;
  final premium = packages[1];
  final mine = MySubscription(enabled: true, premium: false, packageId: free.id, packageName: free.name);
  const checkout = SubscriptionCheckout(clientSecret: 'seti_secret', publishableKey: 'pk_test', customerId: 'cus_1', ephemeralKey: 'ek_1');

  setUpAll(() => registerFallbackValue(const PaymentSheetRequest(clientSecret: '')));

  setUp(() {
    Get.testMode = true;
    subscriptions = MockSubscriptionRepository();
    payments = MockPaymentService();
    Get.put<SubscriptionRepository>(subscriptions);
    Get.put<PaymentService>(payments);
    when(() => subscriptions.packages()).thenAnswer((_) async => packages);
    when(() => subscriptions.mine()).thenAnswer((_) async => mine);
    when(() => subscriptions.checkout(any())).thenAnswer((_) async => checkout);
  });

  tearDown(Get.reset);

  test('loads packages and my plan; isCurrent matches id or packageId', () async {
    final c = Get.put(SubscriptionController());
    await pumpEventQueue();
    expect(c.state.isSuccess, isTrue);
    expect(c.packages.length, packages.length);
    expect(c.mine.value?.packageId, free.id);
    expect(c.isCurrent(free), isTrue);
    expect(c.isCurrent(premium), isFalse);

    c.mine.value = MySubscription(enabled: true, premium: true, packageId: premium.packageId);
    expect(c.isCurrent(premium), isTrue);
    c.mine.value = const MySubscription(enabled: true, premium: false);
    expect(c.isCurrent(free), isFalse);
  });

  test('load error → error state', () async {
    when(() => subscriptions.mine()).thenThrow(const ApiException('Unavailable', statusCode: 503));
    final c = Get.put(SubscriptionController());
    await pumpEventQueue();
    expect(c.state.isError, isTrue);
    expect(c.state.errorMessage.value, 'Unavailable');
  });

  Future<SubscriptionController> open(WidgetTester tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.SUBSCRIPTION);
    final c = Get.put(SubscriptionController());
    await tester.pump();
    clearInteractions(subscriptions);
    return c;
  }

  testWidgets('checkout completed → sheet params, success, reload', (tester) async {
    when(() => payments.present(any())).thenAnswer((_) async => const PaymentResult(PaymentOutcome.completed));
    final c = await open(tester);
    await c.subscribe(premium);
    await pumpTransitions(tester);

    verify(() => subscriptions.checkout(premium.id)).called(1);
    final request = verify(() => payments.present(captureAny())).captured.single as PaymentSheetRequest;
    expect(request.clientSecret, 'seti_secret');
    expect(request.publishableKey, 'pk_test');
    expect(request.customerId, 'cus_1');
    expect(request.ephemeralKey, 'ek_1');
    expect(find.text('You are now subscribed to ${premium.name}'), findsOneWidget);
    verify(() => subscriptions.mine()).called(1);
    expect(c.subscribingId.value, isNull);
    await settleSnackbars(tester);
  });

  testWidgets('checkout cancelled → info, no reload', (tester) async {
    when(() => payments.present(any())).thenAnswer((_) async => const PaymentResult(PaymentOutcome.cancelled));
    final c = await open(tester);
    await c.subscribe(premium);
    await pumpTransitions(tester);
    expect(find.text('Payment cancelled'), findsOneWidget);
    verifyNever(() => subscriptions.mine());
    expect(c.subscribingId.value, isNull);
    await settleSnackbars(tester);
  });

  testWidgets('checkout failed → error message (or fallback)', (tester) async {
    when(() => payments.present(any())).thenAnswer((_) async => const PaymentResult(PaymentOutcome.failed, 'Card declined'));
    final c = await open(tester);
    await c.subscribe(premium);
    await pumpTransitions(tester);
    expect(find.text('Card declined'), findsOneWidget);
    await settleSnackbars(tester);

    when(() => payments.present(any())).thenAnswer((_) async => const PaymentResult(PaymentOutcome.failed));
    await c.subscribe(premium);
    await pumpTransitions(tester);
    expect(find.text('Payment failed. Please try again.'), findsOneWidget);
    verifyNever(() => subscriptions.mine());
    await settleSnackbars(tester);
  });

  testWidgets('checkout server error → message, sheet never shown', (tester) async {
    when(() => subscriptions.checkout(any())).thenThrow(const ApiException('Package unavailable', statusCode: 400));
    final c = await open(tester);
    await c.subscribe(premium);
    await pumpTransitions(tester);
    expect(find.text('Package unavailable'), findsOneWidget);
    verifyZeroInteractions(payments);
    expect(c.subscribingId.value, isNull);
    await settleSnackbars(tester);
  });

  testWidgets('second subscribe while one is running is ignored', (tester) async {
    when(() => payments.present(any())).thenAnswer((_) async => const PaymentResult(PaymentOutcome.cancelled));
    final c = await open(tester);
    c.subscribingId.value = 'busy';
    await c.subscribe(premium);
    verifyNever(() => subscriptions.checkout(any()));
  });

  testWidgets('cancel: dialog dismissed → nothing', (tester) async {
    final c = await open(tester);
    final future = c.cancel();
    await tester.pump();
    await tapDialogButton(tester, 'Keep plan');
    await future;
    verifyNever(() => subscriptions.cancel());
  });

  testWidgets('cancel confirmed → cancel, snackbar, reload', (tester) async {
    when(() => subscriptions.cancel()).thenAnswer((_) async {});
    final c = await open(tester);
    final future = c.cancel();
    await tester.pump();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tapDialogButton(tester, 'Cancel subscription');
    await future;
    await pumpTransitions(tester);
    verify(() => subscriptions.cancel()).called(1);
    verify(() => subscriptions.mine()).called(1);
    expect(find.text('Your subscription will end at the end of the period'), findsOneWidget);
    expect(c.isCancelling.value, isFalse);
    await settleSnackbars(tester);
  });

  testWidgets('cancel error → message', (tester) async {
    when(() => subscriptions.cancel()).thenThrow(const ApiException('No active subscription', statusCode: 404));
    final c = await open(tester);
    final future = c.cancel();
    await tester.pump();
    await tapDialogButton(tester, 'Cancel subscription');
    await future;
    await pumpTransitions(tester);
    expect(find.text('No active subscription'), findsOneWidget);
    expect(c.isCancelling.value, isFalse);
    await settleSnackbars(tester);
  });
}
