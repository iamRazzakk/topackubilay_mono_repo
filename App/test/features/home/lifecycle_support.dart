import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

/// Lets a mocked `GetxService` go through `Get.put` / `Get.reset`
/// (GetX calls `onStart` / `onDelete`, which a bare mock returns null for).
T withLifecycle<T extends GetLifeCycleBase>(T mock) {
  when(() => mock.onStart).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.onDelete).thenReturn(InternalFinalCallback<void>(callback: () {}));
  when(() => mock.initialized).thenReturn(true);
  when(() => mock.isClosed).thenReturn(false);
  return mock;
}
