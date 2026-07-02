import 'package:flutter/material.dart';

import '../../../../core/constants/app_string.dart';
import '../../../../core/theme/app_text_style.dart';

class WelcomeText extends StatelessWidget {
  const WelcomeText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          AppStrings.welcomeBack,
          textAlign: TextAlign.center,
          style: AppTextStyle.title,
        ),
        const SizedBox(height: 12),
        SizedBox(
          child: Text(
            AppStrings.welcomeSubtitle,
            textAlign: TextAlign.center,
            style: AppTextStyle.subtitle,
          ),
        ),
      ],
    );
  }
}