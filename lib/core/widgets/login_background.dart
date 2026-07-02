import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'wave_clipper.dart';

class LoginBackground extends StatelessWidget {
  const LoginBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: ClipPath(
            clipper: WaveClipper(),
            child: Container(
              height: 350,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: [
                    AppColors.primary,
                    AppColors.primaryLight,
                  ],
                ),
              ),
            ),
          ),
        ),

        Positioned(
          bottom: 35,
          left: 0,
          right: 0,
          child: Opacity(
            opacity: .18,
            child: ClipPath(
              clipper: WaveClipper(),
              child: Container(
                height: 260,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}