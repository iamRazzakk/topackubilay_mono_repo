import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/router_harness.dart';

/// Lets a mocked `GetxService` go through `Get.put` / `Get.reset`
/// (GetX calls `onStart` / `onDelete`, which a bare mock returns null for).
T withLifecycle<T extends GetLifeCycleBase>(T mock) {
  when(() => mock.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.initialized).thenReturn(true);
  when(() => mock.isClosed).thenReturn(false);
  return mock;
}

/// Pushes a page holding a [Form] bound to [formKey], so a controller's
/// `formKey.currentState!.validate()` works. [fields] adds validated inputs.
Future<void> pushFormHost(
  WidgetTester tester,
  GlobalKey<FormState> formKey, {
  List<Widget> fields = const [],
  String routeName = '/form-host',
}) async {
  Get.to(
    () => Scaffold(body: Form(key: formKey, child: SingleChildScrollView(child: Column(children: fields)))),
    routeName: routeName,
  );
  await pumpTransitions(tester);
}

/// Taps the dialog action labelled [label] (a `TextButton`).
Future<void> tapDialogButton(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(TextButton, label));
  await pumpTransitions(tester);
}
