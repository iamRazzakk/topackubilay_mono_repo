import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:topackubilay/core/widgets/system_bar_inset.dart';

void main() {
  // A phone with a 48 px bottom bar (Android 3-button nav) or 34 px (iPhone).
  for (final inset in [48.0, 34.0, 0.0]) {
    testWidgets('bottom bar and buttons stay above a $inset px system bar', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 780);
      tester.view.devicePixelRatio = 1;
      tester.view.padding = FakeViewPadding(bottom: inset);
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        MaterialApp(
          builder: SystemBarInset.builder,
          home: Scaffold(
            body: const Align(
              alignment: Alignment.bottomCenter,
              child: Text('Pay now', key: Key('cta')),
            ),
            bottomNavigationBar: NavigationBar(
              key: const Key('nav'),
              destinations: const [
                NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.person), label: 'Me'),
              ],
            ),
          ),
        ),
      );

      final visibleBottom = 780 - inset;
      expect(tester.getRect(find.byKey(const Key('nav'))).bottom, visibleBottom);
      expect(
        tester.getRect(find.byKey(const Key('cta'))).bottom,
        lessThanOrEqualTo(visibleBottom),
      );
      // No double padding: the bar keeps its normal height.
      expect(tester.getRect(find.byKey(const Key('nav'))).height, 80);
    });
  }
}
