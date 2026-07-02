import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../manager/auth_provider.dart';
import 'email_text_field.dart';
import 'forget_password_button.dart';
import 'password_text_field.dart';
class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.onForgotPassword,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onForgotPassword;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Form(
      key: provider.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          EmailTextField(
            controller: provider.emailController,
          ),

          const SizedBox(height: 24),

          PasswordTextField(
            controller: provider.passwordController,
          ),

          const SizedBox(height: 12),

          ForgotPasswordButton(
            onPressed: onForgotPassword,
          ),
        ],
      ),
    );
  }
}