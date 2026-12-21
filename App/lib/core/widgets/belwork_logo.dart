import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_assets.dart';

/// Brand logo (full wordmark or the icon only).
class BelworkLogo extends StatelessWidget {
  const BelworkLogo({super.key, this.height = 48, this.iconOnly = false});

  final double height;
  final bool iconOnly;

  @override
  Widget build(BuildContext context) =>
      SvgPicture.asset(iconOnly ? AppAssets.logoIcon : AppAssets.logo, height: height);
}
