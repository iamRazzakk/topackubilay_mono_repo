import 'package:flutter/material.dart';

/// Keeps every screen above the phone's own bottom bar: Android's
/// 3-button / gesture navigation bar (edge-to-edge on Android 15+) and the
/// iPhone home indicator. Used as `GetMaterialApp.builder`, so screens,
/// bottom bars, sheets and dialogs never slide underneath it, whatever the
/// device. The strip under the app takes the card colour so it blends with
/// the bottom navigation bar.
class SystemBarInset extends StatelessWidget {
  const SystemBarInset({super.key, required this.child});

  final Widget? child;

  static Widget builder(BuildContext context, Widget? child) =>
      SystemBarInset(child: child);

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Theme.of(context).cardColor,
    child: SafeArea(
      top: false,
      left: false,
      right: false,
      child: child ?? const SizedBox.shrink(),
    ),
  );
}
