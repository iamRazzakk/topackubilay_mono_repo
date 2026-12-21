import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

/// Centered spinner (prefer skeletons for page loads).
class AppLoader extends StatelessWidget {
  const AppLoader({super.key, this.size = 28, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => Center(
        child: SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(strokeWidth: 2.6, color: color ?? AppColors.primary),
        ),
      );
}
