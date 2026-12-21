import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/constants/app_strings.dart';
import 'package:topackubilay/core/network/api_exception.dart';
import 'package:topackubilay/core/utils/view_state.dart';

void main() {
  test('starts loading by default, or with the given status', () {
    expect(ViewState().isLoading, isTrue);
    expect(ViewState(ViewStatus.success).isSuccess, isTrue);
  });

  test('run → success when task returns false', () async {
    final state = ViewState(ViewStatus.error);
    await state.run(() async => false);
    expect(state.isSuccess, isTrue);
  });

  test('run → empty when task returns true', () async {
    final state = ViewState();
    await state.run(() async => true);
    expect(state.isEmpty, isTrue);
  });

  test('run shows loading while running unless silent', () async {
    final state = ViewState(ViewStatus.success);
    final seen = <ViewStatus>[];
    await state.run(() async {
      seen.add(state.status.value);
      return false;
    });
    await state.run(() async {
      seen.add(state.status.value);
      return false;
    }, silent: true);
    expect(seen, [ViewStatus.loading, ViewStatus.success]);
  });

  test('ApiException → error with message and network flag', () async {
    final state = ViewState();
    await state.run(() async => throw const ApiException('Server said no', statusCode: 500));
    expect(state.isError, isTrue);
    expect(state.errorMessage.value, 'Server said no');
    expect(state.isNetworkError.value, isFalse);

    await state.run(() async => throw const ApiException(AppStrings.noInternet, isNetwork: true));
    expect(state.isNetworkError.value, isTrue);
    expect(state.errorMessage.value, AppStrings.noInternet);
  });

  test('other errors → generic message', () async {
    final state = ViewState();
    await state.run(() async => throw StateError('x'));
    expect(state.isError, isTrue);
    expect(state.errorMessage.value, AppStrings.genericError);
    expect(state.isNetworkError.value, isFalse);
  });

  test('fail and succeed set status directly', () {
    final state = ViewState();
    state.fail('bad', isNetwork: true);
    expect(state.isError, isTrue);
    expect(state.errorMessage.value, 'bad');
    expect(state.isNetworkError.value, isTrue);
    state.succeed();
    expect(state.isSuccess, isTrue);
    state.succeed(isEmpty: true);
    expect(state.isEmpty, isTrue);
  });
}
