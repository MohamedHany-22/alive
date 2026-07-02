import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class DividerWidget extends StatelessWidget {
  const DividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider( thickness: 1, color: AppColors.white)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'or continue with',
            style: TextStyle(
              color: AppColors.white
            ),
          ),
        ),
        Expanded(child: Divider(thickness: 1, color: AppColors.white,)),
      ],
    );
  }
}