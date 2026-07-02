import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/app_dialogs/app_dialogs.dart';
import '../../../core/router/routes.dart';
import '../services/auth_services.dart';
import '../services/firestore_services.dart';

class AuthProvider extends ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController rePasswordController =
  TextEditingController();

  final TextEditingController otpController =
  TextEditingController();

  final formKey = GlobalKey<FormState>();

  ValueNotifier<bool> password = ValueNotifier<bool>(true);

  bool isLoading = false;
  bool isShowPassword = true;

  String verificationId = '';
  String selectedCountry = 'Egypt';
  String selectedCountryCode = '+20';
  String selectedCountryFlag = '🇪🇬';

  void changeCountry({
    required String country,
    required String countryCode,
    required String countryFlag,
  }) {
    selectedCountry = country;
    selectedCountryCode = countryCode;
    selectedCountryFlag = countryFlag;
    notifyListeners();
  }

  String get fullPhoneNumber =>
      '$selectedCountryCode${phoneController.text.trim()}';

  Future<void> createAccount(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    isShowPassword = false;
    notifyListeners();

    if (formKey.currentState!.validate()) {
      try {
        await AuthServices.createAccount(
          emailController.text.trim(),
          passwordController.text.trim(),
          nameController.text.trim(),
          phone: phoneController.text.trim(),
          country: selectedCountry,
          countryCode: selectedCountryCode,
          fullPhone: fullPhoneNumber,
        );

        AppDialogs.showMessage(
          context,
          title: 'please Check Your Email Inbox',
        );
      } catch (e) {
        AppDialogs.showMessage(
          context,
          title: e.toString(),
          type: MessageType.error,
        );
      }
    }

    isLoading = false;
    isShowPassword = true;
    notifyListeners();
  }

  Future<void> login(BuildContext context) async {
    isLoading = true;
    notifyListeners();

    isShowPassword = false;
    notifyListeners();

    if (formKey.currentState!.validate()) {
      try {
        final input = emailController.text.trim();

        if (_isEmail(input)) {
          final user = await AuthServices.login(
            input,
            passwordController.text.trim(),
          );

          if (user.user!.emailVerified) {
            context.go(Routes.home);

            AppDialogs.showMessage(
              context,
              title: 'Welcome, ${user.user?.displayName ?? ''}',
            );
          } else {
            AppDialogs.showMessage(
              context,
              title: 'Email Not Verified, Check Your Email',
              type: MessageType.error,
            );
          }
        } else if (_isPhoneNumber(input)) {
          final user = await FirestoreServices.getUserByPhone(input);

          if (user == null) {
            AppDialogs.showMessage(
              context,
              title: 'Phone number is not registered.',
              type: MessageType.error,
            );
          } else {
            await sendOtp(
              context,
              user['fullPhone'],
            );
          }
        } else {
          AppDialogs.showMessage(
            context,
            title: 'Please enter a valid email or phone number.',
            type: MessageType.error,
          );
        }
      } catch (e) {
        AppDialogs.showMessage(
          context,
          title: e.toString(),
          type: MessageType.error,
        );
      }
    }

    isLoading = false;
    isShowPassword = true;
    notifyListeners();
  }

  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final user = await AuthServices.signInWithGoogle();

      if (user != null) {
        context.go(Routes.home);

        AppDialogs.showMessage(
          context,
          title: 'Welcome, ${user.displayName ?? ''}',
        );
      }
    } catch (e) {
      AppDialogs.showMessage(
        context,
        title: e.toString(),
        type: MessageType.error,
      );
    }
  }

  Future<void> sendOtp(
      BuildContext context,
      String phoneNumber,
      ) async {
    try {
      await AuthServices.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        codeSent: (verificationId, forceResendingToken) {
          this.verificationId = verificationId;
          context.go(Routes.otp);
        },
        verificationCompleted: (credential) async {
          await AuthServices.signInWithPhoneCredential(
            credential,
          );

          context.go(Routes.home);
        },
        verificationFailed: (e) {
          AppDialogs.showMessage(
            context,
            title: e.message ?? 'Verification Failed',
            type: MessageType.error,
          );
        },
        codeAutoRetrievalTimeout: (verificationId) {
          this.verificationId = verificationId;
        },
      );
    } catch (e) {
      AppDialogs.showMessage(
        context,
        title: e.toString(),
        type: MessageType.error,
      );
    }
  }

  Future<void> verifyOtp(
      BuildContext context,
      ) async {
    try {
      await AuthServices.verifyOtp(
        verificationId: verificationId,
        smsCode: otpController.text.trim(),
      );

      context.go(Routes.home);
    } catch (e) {
      AppDialogs.showMessage(
        context,
        title: e.toString(),
        type: MessageType.error,
      );
    }
  }

  bool _isEmail(String value) {
    return RegExp(
      r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(value.trim());
  }

  bool _isPhoneNumber(String value) {
    return RegExp(
      r'^[0-9]{6,15}$',
    ).hasMatch(value.trim());
  }
}