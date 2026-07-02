import 'package:assignmentwork1/features/auth/presentation/screens/register_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_style.dart';

class BottomSignupText extends StatelessWidget {
  const BottomSignupText({
    super.key,
    this.onSignUp,
  });

  final VoidCallback? onSignUp;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text.rich(
          TextSpan(
          text: "Don't have an account? ",
        style: AppTextStyle.body.copyWith(
            color: AppColors.white.withValues(alpha: .95),
          fontSize: 15,
         ),
          children: [
        TextSpan(
            text: "Sign Up",
            style: AppTextStyle.body.copyWith(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.white),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => RegisterScreen(),));
              })
      ])),
      // child: RichText(
      //   text: TextSpan(
      //     style: AppTextStyle.body.copyWith(
      //       color: AppColors.white.withOpacity(.95),
      //       fontSize: 15,
      //     ),
      //     children: [
      //       const TextSpan(
      //         text: "Don't have an account? ",
      //       ),
      //       WidgetSpan(
      //         alignment: PlaceholderAlignment.middle,
      //         child: GestureDetector(
      //           onTap: onSignUp,
      //           child: Text(
      //             "Sign Up",
      //             style: AppTextStyle.body.copyWith(
      //               color: AppColors.white,
      //               fontSize: 15,
      //               fontWeight: FontWeight.w700,
      //               decoration: TextDecoration.underline,
      //               decorationColor: AppColors.white,
      //               decorationThickness: 2,
      //             ),
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
