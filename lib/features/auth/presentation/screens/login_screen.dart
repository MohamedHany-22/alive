import 'package:assignmentwork1/core/widgets/login_background.dart';
import 'package:assignmentwork1/features/auth/manager/auth_provider.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/auth_logo.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/bottom_signup_text.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/divider_widget.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/login_button.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/login_form/email_text_field.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/login_form/login_form.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/login_form/password_text_field.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/welcome_text.dart';
import 'package:assignmentwork1/features/home/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_assets.dart';
import '../widgets/social_login_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  void dispose() {
    // TODO: implement dispose
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void onForgotPassword() {}

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthProvider(),
      child: Scaffold(
        body: Stack(
          children: [
            LoginBackground(),
            SafeArea(child: Consumer<AuthProvider>(
              builder: (context, provider, child) {
                return SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 34.h,
                        ),
                        const AuthLogo(),
                        SizedBox(
                          height: 20.h,
                        ),
                        const WelcomeText(),
                        SizedBox(
                          height: 26.h,
                        ),
                        LoginForm(
                            emailController: provider.emailController,
                            passwordController: provider.passwordController,
                            onForgotPassword: onForgotPassword),
                        SizedBox(
                          height: 24.h,
                        ),
                        LoginButton(
                            isLoading: provider.isLoading,
                            text: 'Login',
                            onPressed: () {
                          provider.login(context);
                        }),
                        SizedBox(
                          height: 30.h,
                        ),
                        const DividerWidget(),
                        SizedBox(
                          height: 24.h,
                        ),
                        SocialLoginButton(
                          icon: Image.asset(
                            AppAssets.google,
                            width: 20,
                          ),
                          text: 'Continue with Google',
                          onPressed: () async {
                           await provider.signInWithGoogle(context);
                          },
                        ),
                        SizedBox(
                          height: 16.h,
                        ),
                        SocialLoginButton(
                          icon: Image.asset(
                            AppAssets.facebook,
                            width: 30,
                          ),
                          text: 'Continue with Facebook',
                          onPressed: () {},
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        BottomSignupText(),
                        SizedBox(
                          height: 24.h,
                        )
                      ],
                    ),
                  ),
                );
              },
            )),
          ],
        ),
      ),
    );
  }
}
