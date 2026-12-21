import 'package:get/get.dart';

import '../constants/app_strings.dart';
import '../network/api_exception.dart';

enum ViewStatus { loading, success, empty, error }

/// Page status for a screen that loads data.
///
/// ```dart
/// Future<void> load({bool refresh = false}) => state.run(() async {
///   jobs.assignAll((await _jobs.list()).items);
///   return jobs.isEmpty;               // → ViewStatus.empty
/// }, silent: refresh);
/// ```
class ViewState {
  ViewState([ViewStatus initial = ViewStatus.loading]) : status = initial.obs;

  final Rx<ViewStatus> status;
  final RxString errorMessage = ''.obs;
  final RxBool isNetworkError = false.obs;

  bool get isLoading => status.value == ViewStatus.loading;
  bool get isSuccess => status.value == ViewStatus.success;
  bool get isEmpty => status.value == ViewStatus.empty;
  bool get isError => status.value == ViewStatus.error;

  /// Runs [task]; it returns true when there is nothing to show.
  /// [silent] keeps the current content visible (pull to refresh).
  Future<void> run(Future<bool> Function() task, {bool silent = false}) async {
    if (!silent) status.value = ViewStatus.loading;
    try {
      final isEmpty = await task();
      status.value = isEmpty ? ViewStatus.empty : ViewStatus.success;
    } on ApiException catch (error) {
      fail(error.message, isNetwork: error.isNetwork);
    } catch (_) {
      fail(AppStrings.genericError);
    }
  }

  void fail(String message, {bool isNetwork = false}) {
    errorMessage.value = message;
    isNetworkError.value = isNetwork;
    status.value = ViewStatus.error;
  }

  void succeed({bool isEmpty = false}) => status.value = isEmpty ? ViewStatus.empty : ViewStatus.success;
}
