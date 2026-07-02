import 'package:assignmentwork1/core/constants/app_assets.dart';
import 'package:flutter/material.dart';

class AuthLogo extends StatelessWidget {
  const AuthLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 25,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: Image.asset(
          AppAssets.logo,
          width: 95,
          height: 95,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}