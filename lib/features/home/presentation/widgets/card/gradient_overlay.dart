import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

class GradientOverlay extends StatelessWidget {
  const GradientOverlay({
    super.key,
    this.opacity = .75,
  });

  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [
                .0,
                .55,
                1,
              ],
              colors: [
                AppColors.transparent,
                AppColors.transparent,
                AppColors.black.withValues(alpha: opacity),
              ],
            ),
          ),
        ),
      ),
    );
  }
}