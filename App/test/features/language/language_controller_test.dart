import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:topackubilay/app/routes/app_routes.dart';
import 'package:topackubilay/features/language/controllers/language_controller.dart';
import 'package:topackubilay/features/language/views/language_view.dart';

import '../../helpers/mocks.dart';
import '../../helpers/router_harness.dart';

void main() {
  late MockStorageService storage;

  setUp(() {
    storage = inMemoryStorage(languageSelected: false);
    when(() => storage.saveLanguage(any())).thenAnswer((_) async {});
  });
  tearDown(Get.reset);

  test('starts with the stored language', () {
    final controller = LanguageController(storage);
    expect(controller.selected.value, 'en');
  });

  testWidgets('select + next saves the language and goes to login', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.LANGUAGE);
    final controller = LanguageController(storage);

    controller.select('fr');
    expect(controller.selected.value, 'fr');
    await controller.next();
    await pumpTransitions(tester);

    verify(() => storage.saveLanguage('fr')).called(1);
    expect(Get.currentRoute, Routes.LOGIN);
  });

  testWidgets('the view: tap a language, then Next', (tester) async {
    await pumpRouterHarness(tester, initialRoute: Routes.SPLASH);
    Get.put(LanguageController(storage));
    Get.to(() => const LanguageView());
    await pumpTransitions(tester);

    expect(find.text('English'), findsOneWidget);
    await tester.tap(find.text('Nederlands'));
    await tester.pump();
    expect(Get.find<LanguageController>().selected.value, 'nl');

    await tester.tap(find.text('Next'));
    await pumpTransitions(tester);

    verify(() => storage.saveLanguage('nl')).called(1);
    expect(Get.currentRoute, Routes.LOGIN);
  });
}
