import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mental_app/screens/sign_in_screen.dart';
import 'package:mental_app/widget/custom_scaffold_fade.dart';

class SecuritySplashScreen extends StatefulWidget {
  const SecuritySplashScreen({super.key});

  @override
  State<SecuritySplashScreen> createState() => _SecuritySplashScreenState();
}

class _SecuritySplashScreenState extends State<SecuritySplashScreen> {
  @override
  void initState() {
    super.initState();
    // Wait 5 seconds, then navigate to the next page
    Timer(const Duration(seconds: 5), () {
      Get.to(() => const SignInScreen(), transition: Transition.rightToLeftWithFade, duration: Duration(milliseconds: 600));
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      showBackButton: false,
      child: Center(
        child: Lottie.asset(
          'assets/lottie/DATA SECURITY.json', // 👈 use your actual Lottie file path
          width: 250,
          height: 250,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
