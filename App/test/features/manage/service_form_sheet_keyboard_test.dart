import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:topackubilay/features/manage/views/widgets/service_form_sheet.dart';

import '../../helpers/overflow_harness.dart';

void main() {
  tearDown(Get.reset);

  // Regression: the sheet added the keyboard height on top of the lift that
  // Get.bottomSheet already applies, leaving a blank gap above the keyboard
  // and cutting the form off.
  testWidgets('Get.bottomSheet form sits right on top of the keyboard', (
    tester,
  ) async {
    const size = Size(360, 780);
    const keyboard = 300.0;
    await pumpForOverflow(
      tester,
      const Scaffold(body: SizedBox()),
      size: size,
      locale: 'en',
    );
    tester.view.viewInsets = const FakeViewPadding(bottom: keyboard);
    addTearDown(tester.view.resetViewInsets);

    ServiceFormSheet.show(
      onSubmit: ({required name, required price, required level}) async => true,
    );
    await tester.pumpAndSettle();

    final form = tester.getRect(
      find.descendant(
        of: find.byType(ServiceFormSheet),
        matching: find.byType(SingleChildScrollView),
      ),
    );
    expect(form.bottom, moreOrLessEquals(size.height - keyboard, epsilon: 1));
    expectNoOverflow(tester);
  });
}
