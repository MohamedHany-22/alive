import 'package:assignmentwork1/core/router/routes.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/auth_logo.dart';
import 'package:assignmentwork1/features/auth/presentation/widgets/login_button.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../manager/auth_provider.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return ChangeNotifierProvider(
      create: (BuildContext context) => AuthProvider(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Register',
            style: theme.textTheme.titleLarge!.copyWith(
              color: AppColors.primary,
            ),
          ),
        ),
        body: SafeArea(
          child: Consumer<AuthProvider>(
            builder: (context, provider, child) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SingleChildScrollView(
                  child: Form(
                    key: provider.formKey,
                    child: Column(
                      children: [
                        const SizedBox(height: 12),

                        Center(
                          child: Hero(
                            tag: 'logo',
                            child: AuthLogo(),
                          ),
                        ),

                        const SizedBox(height: 12),

                        TextFormField(
                          controller: provider.nameController,
                          onTapOutside: (event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.person),
                            hintText: 'Name',
                          ),
                        ),

                        const SizedBox(height: 12),

                        TextFormField(
                          controller: provider.emailController,
                          onTapOutside: (event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                          validator: (value) {
                            final bool emailValid = RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                            ).hasMatch(value ?? "");

                            if (value == null || value.isEmpty) {
                              return 'Enter Email';
                            } else if (!emailValid) {
                              return 'Invalid Email';
                            } else {
                              return null;
                            }
                          },
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.mail_outline),
                            hintText: 'Email',
                          ),
                        ),

                        const SizedBox(height: 12),

                        InkWell(
                          onTap: () {
                            showCountryPicker(
                              context: context,
                              showPhoneCode: true,
                              onSelect: (country) {
                                provider.changeCountry(
                                  country: country.name,
                                  countryCode: '+${country.phoneCode}',
                                  countryFlag: country.flagEmoji,
                                );
                              },
                            );
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 15,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade400),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  provider.selectedCountryFlag,
                                  style: const TextStyle(fontSize: 22),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    provider.selectedCountry,
                                  ),
                                ),
                                Text(provider.selectedCountryCode),
                                const Icon(Icons.arrow_drop_down),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        TextFormField(
                          controller: provider.phoneController,
                          keyboardType: TextInputType.phone,
                          onTapOutside: (event) {
                            FocusManager.instance.primaryFocus?.unfocus();
                          },
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Enter Phone Number';
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Text(
                                provider.selectedCountryCode,
                                style: const TextStyle(fontSize: 16),
                              ),
                            ),
                            hintText: 'Phone Number',
                          ),
                        ),

                        const SizedBox(height: 12),

                        ValueListenableBuilder(
                          valueListenable: provider.password,
                          builder: (context, value, child) {
                            return TextFormField(
                              controller: provider.passwordController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please , Enter Password';
                                } else if (value.length < 6) {
                                  return 'Password Must Be More Than 6 Char';
                                } else {
                                  return null;
                                }
                              },
                              onTapOutside: (event) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              obscureText: value,
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.lock),
                                hintText: 'Password',
                                suffixIcon: InkWell(
                                  onTap: () {
                                    provider.password.value =
                                    !provider.password.value;
                                  },
                                  child: Icon(
                                    provider.isShowPassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 12),

                        ValueListenableBuilder(
                          valueListenable: provider.password,
                          builder: (context, value, child) {
                            return TextFormField(
                              controller: provider.rePasswordController,
                              validator: (value) {
                                if (value !=
                                    provider.passwordController.text) {
                                  return 'Password Not Matched';
                                } else {
                                  return null;
                                }
                              },
                              onTapOutside: (event) {
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              obscureText: value,
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.lock),
                                hintText: 'Re-Password',
                                suffixIcon: InkWell(
                                  onTap: () {
                                    provider.password.value =
                                    !provider.password.value;
                                  },
                                  child: Icon(
                                    provider.isShowPassword
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 12),

                        LoginButton(
                          isLoading: provider.isLoading,
                          text: 'Create Account',
                          onPressed: () {
                            provider.createAccount(context);
                          },
                        ),

                        const SizedBox(height: 12),

                        Text.rich(
                          TextSpan(
                            text: 'Already Have Account ?',
                            children: [
                              TextSpan(
                                text: ' Login',
                                style: theme.textTheme.bodyLarge!.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FontStyle.italic,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.primary,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    context.go(Routes.login);
                                  },
                              )
                            ],
                          ),
                        ),

                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}