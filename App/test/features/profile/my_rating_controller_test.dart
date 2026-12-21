import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/services/session_service.dart';
import 'package:topackubilay/data/models/review_models.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/data/repositories/review_repository.dart';
import 'package:topackubilay/features/profile/controllers/my_rating_controller.dart';

import '../../helpers/fixtures.dart';
import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';
import 'test_support.dart';

void main() {
  late MockReviewRepository reviews;
  late MockSessionService session;
  final page = pageFixture('my_reviews_page', ReviewModel.fromJson);
  final review = page.items.first;
  final appeal = AppealModel.fromJson(loadFixtureMap('appeal'));

  setUp(() {
    Get.testMode = true;
    reviews = MockReviewRepository();
    session = withLifecycle(fakeSession(
      user: UserModel.fromJson({
        ...loadFixtureMap('profile_user'),
        'rating': {'average': 4.5, 'count': 12},
      }),
    ));
    Get.put<ReviewRepository>(reviews);
    Get.put<SessionService>(session);
    when(() => reviews.mine(page: any(named: 'page'))).thenAnswer((_) async => page);
  });

  tearDown(Get.reset);

  List<Widget> fields(MyRatingController c) => [
        FormField<String>(
          validator: (_) => c.validateCategory(c.appealCategory.value),
          builder: (state) => Text(state.errorText ?? ''),
        ),
        TextFormField(controller: c.descriptionController, validator: c.validateDescription),
      ];

  test('loads my reviews; rating comes from the session user', () async {
    final c = Get.put(MyRatingController());
    await pumpEventQueue();
    verify(() => reviews.mine(page: 1)).called(1);
    expect(c.reviews.items.map((r) => r.id), [review.id]);
    expect(c.reviews.state.isSuccess, isTrue);
    expect(c.rating.average, 4.5);
    expect(c.rating.count, 12);
  });

  test('empty and error states', () async {
    when(() => reviews.mine(page: any(named: 'page'))).thenAnswer((_) async => pageOf<ReviewModel>([]));
    final c = Get.put(MyRatingController());
    await pumpEventQueue();
    expect(c.reviews.state.isEmpty, isTrue);

    when(() => reviews.mine(page: any(named: 'page'))).thenThrow(const ApiException('Server error', statusCode: 500));
    await c.reviews.refresh();
    expect(c.reviews.state.isError, isTrue);
    expect(c.reviews.state.errorMessage.value, 'Server error');
  });

  test('validators and prepareAppeal reset', () {
    final c = MyRatingController();
    expect(c.validateCategory(null), 'Choose a reason');
    expect(c.validateCategory('unfair'), isNull);
    expect(c.validateDescription('a' * 1001), 'Use at most 1000 characters');
    expect(c.validateDescription(null), isNull);
    c.appealCategory.value = 'unfair';
    c.descriptionController.text = 'text';
    c.prepareAppeal();
    expect(c.appealCategory.value, isNull);
    expect(c.descriptionController.text, isEmpty);
  });

  testWidgets('appeal without a reason → false, no request', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.MY_RATING);
    final c = Get.put(MyRatingController());
    await pushFormHost(tester, c.appealFormKey, fields: fields(c));
    expect(await c.submitAppeal(review), isFalse);
    await tester.pump();
    expect(find.text('Choose a reason'), findsOneWidget);
    verifyNever(() => reviews.appeal(any(), category: any(named: 'category'), description: any(named: 'description')));
  });

  testWidgets('appeal sent → true, args, snackbar, silent reload', (tester) async {
    when(() => reviews.appeal(any(), category: any(named: 'category'), description: any(named: 'description')))
        .thenAnswer((_) async => appeal);
    await pumpRouterHarness(tester, initialRoute: Routes.MY_RATING);
    final c = Get.put(MyRatingController());
    await pushFormHost(tester, c.appealFormKey, fields: fields(c));
    c.appealCategory.value = 'unfair';
    c.descriptionController.text = '  The job was cancelled by the customer  ';
    expect(await c.submitAppeal(review), isTrue);
    await pumpTransitions(tester);

    verify(() => reviews.appeal(review.id, category: 'unfair', description: 'The job was cancelled by the customer')).called(1);
    verify(() => reviews.mine(page: 1)).called(2);
    expect(find.text('Your appeal has been submitted'), findsOneWidget);
    expect(c.isSubmittingAppeal.value, isFalse);
    await settleSnackbars(tester);
  });

  testWidgets('appeal error → false and message', (tester) async {
    when(() => reviews.appeal(any(), category: any(named: 'category'), description: any(named: 'description')))
        .thenThrow(const ApiException('Already appealed', statusCode: 409));
    await pumpRouterHarness(tester, initialRoute: Routes.MY_RATING);
    final c = Get.put(MyRatingController());
    await pushFormHost(tester, c.appealFormKey, fields: fields(c));
    c.appealCategory.value = 'unfair';
    expect(await c.submitAppeal(review), isFalse);
    await pumpTransitions(tester);
    expect(find.text('Already appealed'), findsOneWidget);
    expect(c.isSubmittingAppeal.value, isFalse);
    await settleSnackbars(tester);
  });
}
