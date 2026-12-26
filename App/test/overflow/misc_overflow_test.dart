import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:topackubilay/core/utils/view_state.dart';
import 'package:topackubilay/core/widgets/app_button.dart';
import 'package:topackubilay/core/widgets/app_dropdown.dart';
import 'package:topackubilay/core/widgets/confirm_dialog.dart';
import 'package:topackubilay/core/widgets/empty_state.dart';
import 'package:topackubilay/core/widgets/error_state_widget.dart';
import 'package:topackubilay/core/widgets/state_view.dart';
import 'package:topackubilay/data/models/user_model.dart';
import 'package:topackubilay/features/error/views/error_views.dart';
import 'package:topackubilay/features/language/controllers/language_controller.dart';
import 'package:topackubilay/features/language/views/language_view.dart';
import 'package:topackubilay/features/main_nav/controllers/main_nav_controller.dart';
import 'package:topackubilay/features/main_nav/models/nav_tab.dart';
import 'package:topackubilay/features/main_nav/views/main_nav_view.dart';
import 'package:topackubilay/features/splash/views/splash_view.dart';

import '../helpers/mocks.dart';
import '../helpers/overflow_harness.dart';

/// Language, error pages, splash, bottom navigation and the shared widgets
/// in core/widgets.
void main() {
  setUpAll(registerFallbacks);
  tearDown(Get.reset);

  group('core widgets', () {
    overflowMatrix('AppButton variants with long labels and icons', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        Builder(
          builder: (_) => Column(
            children: [
              for (final variant in AppButtonVariant.values) ...[
                AppButton(
                  label: longText,
                  icon: Icons.chat_bubble_outline_rounded,
                  variant: variant,
                  onPressed: () {},
                ),
                AppButton(label: longWord, variant: variant, onPressed: () {}),
                AppButton(
                  label: longWord,
                  variant: variant,
                  isLoading: true,
                  onPressed: () {},
                ),
              ],
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      label: longWord,
                      icon: Icons.chat,
                      variant: AppButtonVariant.outline,
                      height: 44,
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 2,
                    child: AppButton(
                      label: longText,
                      height: 44,
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              AppButton(label: longWord, expand: false, onPressed: () {}),
            ],
          ),
        ),
        size: size,
        locale: locale,
        wrapInScaffold: true,
      );
      expectNoOverflow(tester);
    });

    overflowMatrix('EmptyState / ErrorStateWidget with long texts', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        Scaffold(
          body: Column(
            children: [
              Expanded(
                child: EmptyState(
                  title: longText,
                  message: longText,
                  actionLabel: longWord,
                  onAction: () {},
                ),
              ),
              Expanded(
                child: ErrorStateWidget(message: longText, onRetry: () {}),
              ),
              Expanded(
                child: ErrorStateWidget(
                  message: longWord,
                  isNetwork: true,
                  onRetry: () {},
                ),
              ),
            ],
          ),
        ),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
    });

    overflowMatrix('StateView empty / error defaults', (
      tester,
      size,
      locale,
    ) async {
      final empty = ViewState()..status.value = ViewStatus.empty;
      final error = ViewState()
        ..status.value = ViewStatus.error
        ..errorMessage.value = longText
        ..isNetworkError.value = true;
      await pumpForOverflow(
        tester,
        Scaffold(
          body: Column(
            children: [
              Expanded(
                child: StateView(
                  state: empty,
                  onRetry: () {},
                  builder: (_) => const SizedBox(),
                ),
              ),
              Expanded(
                child: StateView(
                  state: error,
                  onRetry: () {},
                  builder: (_) => const SizedBox(),
                ),
              ),
            ],
          ),
        ),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
    });

    overflowMatrix('AppDropdown with long label / items', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        Builder(
          builder: (_) => AppDropdown<String>(
            label: longText,
            hint: longWord,
            items: [longText, longWord],
            value: longWord,
            itemLabel: (item) => item,
            onChanged: (_) {},
          ),
        ),
        size: size,
        locale: locale,
        wrapInScaffold: true,
      );
      expectNoOverflow(tester);
    });

    overflowMatrix('confirm dialog with long texts and default labels', (
      tester,
      size,
      locale,
    ) async {
      await pumpForOverflow(
        tester,
        const Scaffold(body: SizedBox()),
        size: size,
        locale: locale,
      );
      showConfirmDialog(title: longText, message: longText, destructive: true);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expectNoOverflow(tester);
      expect(find.byType(AlertDialog), findsOneWidget);
      // Button labels are app strings, so long-but-realistic ones.
      showConfirmDialog(
        title: longWord,
        message: longWord,
        confirmLabel: 'Ja, mein Konto und alle Daten endgültig löschen',
        cancelLabel: 'Nein, abbrechen und zurückgehen',
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expectNoOverflow(tester);
    });
  });

  group('screens', () {
    overflowMatrix('LanguageView (first launch and from profile)', (
      tester,
      size,
      locale,
    ) async {
      final storage = inMemoryStorage(languageSelected: false);
      Get.put(LanguageController(storage, applyLanguage: (_) async {}));
      await pumpForOverflow(
        tester,
        const LanguageView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
      expect(find.text('Deutsch'), findsOneWidget);
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
      await tester.pump();
      expectNoOverflow(tester);
    });

    for (final (name, page) in [
      ('NoInternetView', const NoInternetView()),
      ('NoDataView', const NoDataView()),
      ('NotFoundView', const NotFoundView()),
    ]) {
      overflowMatrix(name, (tester, size, locale) async {
        await pumpForOverflow(tester, page, size: size, locale: locale);
        expectNoOverflow(tester);
        expect(find.byType(AppButton), findsOneWidget);
      });
    }

    overflowMatrix('SplashView', (tester, size, locale) async {
      await pumpForOverflow(
        tester,
        const SplashView(),
        size: size,
        locale: locale,
      );
      expectNoOverflow(tester);
    });

    for (final (role, fixture) in [
      (UserRole.customer, 'auth_session_customer'),
      (UserRole.technician, 'auth_session_technician_pending'),
      (UserRole.employee, 'auth_session_employee'),
    ]) {
      overflowMatrix('MainNavView bottom bar (${role.name})', (
        tester,
        size,
        locale,
      ) async {
        final controller = Get.put(
          MainNavController(fakeSession(user: userFromSession(fixture))),
        );
        // Same tabs and labels, placeholder pages (the real tabs have their own tests).
        controller.tabs.assignAll([
          for (final tab in controller.tabs)
            NavTab(
              id: tab.id,
              labelOf: tab.labelOf,
              icon: tab.icon,
              page: () => const SizedBox(),
            ),
        ]);
        await pumpForOverflow(
          tester,
          const MainNavView(),
          size: size,
          locale: locale,
        );
        expectNoOverflow(tester);
        expect(
          find.byType(NavigationDestination),
          findsNWidgets(controller.tabs.length),
        );
        for (var i = 0; i < controller.tabs.length; i++) {
          controller.select(i);
          await tester.pump(const Duration(milliseconds: 300));
          expectNoOverflow(tester);
        }
      });
    }
  });
}
