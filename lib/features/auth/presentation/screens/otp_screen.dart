import 'package:assignmentwork1/features/auth/manager/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_style.dart';
import '../../../../core/widgets/login_background.dart';
import '../widgets/login_button.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const LoginBackground(),

          SafeArea(
            child: Consumer<AuthProvider>(
              builder: (context, provider, child) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 30.h),

                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_ios),
                      ),

                      SizedBox(height: 30.h),

                      Text(
                        "Verify Phone",
                        style: AppTextStyle.title,
                      ),

                      SizedBox(height: 12.h),

                      Text(
                        "Enter the verification code sent to your phone number.",
                        style: AppTextStyle.subtitle,
                      ),

                      SizedBox(height: 40.h),

                      Text(
                        "OTP Code",
                        style: TextStyle(
                          color: AppColors.hint,
                          fontSize: 15.sp,
                        ),
                      ),

                      SizedBox(height: 12.h),

                      SizedBox(
                        height: 55.h,
                        child: TextFormField(
                          controller: provider.otpController,
                          keyboardType: TextInputType.number,
                          maxLength: 6,
                          style: AppTextStyle.body,
                          decoration: InputDecoration(
                            counterText: "",
                            hintText: "Enter OTP",
                            filled: true,
                            fillColor: AppColors.lightGrey,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16.r),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16.r),
                              borderSide: const BorderSide(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 32.h),

                      LoginButton(
                        isLoading: provider.isLoading,
                        text: "Verify",
                        onPressed: () {
                          provider.verifyOtp(context);
                        },
                      ),

                      SizedBox(height: 20.h),

                      Center(
                        child: TextButton(
                          onPressed: () {
                            provider.sendOtp(
                              context,
                              provider.emailController.text.trim(),
                            );
                          },
                          child: const Text(
                            "Resend Code",
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}