import 'package:assignmentwork1/features/auth/manager/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_input_decoration.dart';
import '../../../../../core/theme/app_text_style.dart';

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({
    super.key,
    this.controller,
    this.validator,
    this.onChanged,
    this.focusNode,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();

    final decoration = AppInputDecoration.auth(
      hint: 'Enter your password',
      suffixIcon: IconButton(
        splashRadius: 20,
        onPressed: () {
          setState(() {
            _obscureText = !_obscureText;
          });
        },
        icon: Icon(
          _obscureText
              ? Icons.visibility_off_outlined
              : Icons.visibility_outlined,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Password',
          style: TextStyle(color: AppColors.hint , fontSize: 15 ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 55,
          child: TextFormField(
            controller: provider.passwordController,
            focusNode: widget.focusNode,
            obscureText: _obscureText,
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
            autofillHints: const [
              AutofillHints.password,
            ],
            style: AppTextStyle.body,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please , Enter Password';
              } else if (value.length < 6) {
                return 'Password Must Be More Than 6 Char';
              } else {
                return null;
              }
            },
            onChanged: widget.onChanged,
            onTapOutside: (_) {
              FocusScope.of(context).unfocus();
            },
            decoration: decoration,
          ),
        ),
      ],
    );
  }
}