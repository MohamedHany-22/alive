import 'package:assignmentwork1/core/theme/app_colors.dart';
import 'package:assignmentwork1/features/auth/manager/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../core/theme/app_input_decoration.dart';
import '../../../../../core/theme/app_text_style.dart';

class EmailTextField extends StatelessWidget {
  const EmailTextField({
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
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();

    final decoration = AppInputDecoration.auth(
      hint: 'Enter Registered Email or Phone No.',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Email ID or Phone Number',
          style: TextStyle(
            color: AppColors.hint,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 55,
          child: TextFormField(
            controller: provider.emailController,
            focusNode: focusNode,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autofillHints: const [
              AutofillHints.email,
              AutofillHints.telephoneNumber,
            ],
            textCapitalization: TextCapitalization.none,
            autocorrect: false,
            enableSuggestions: false,
            style: AppTextStyle.body,
            validator: (value) {
              final input = value?.trim() ?? '';

              if (input.isEmpty) {
                return 'Please enter your email or phone number';
              }

              if (input.contains('@')) {
                final isEmail = RegExp(
                  r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(input);

                if (!isEmail) {
                  return 'Invalid email address';
                }
              }

              return null;
            },
            onChanged: onChanged,
            onFieldSubmitted: (_) {
              FocusScope.of(context).nextFocus();
            },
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