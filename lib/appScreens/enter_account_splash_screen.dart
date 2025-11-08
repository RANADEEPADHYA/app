import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mental_app/widget/custom_scaffold_fade.dart';
import 'home.dart';


class EnterAccountSplashScreen extends StatefulWidget {
  const EnterAccountSplashScreen({super.key});

  @override
  State<EnterAccountSplashScreen> createState() => _EnterAccountSplashScreenState();
}

class _EnterAccountSplashScreenState extends State<EnterAccountSplashScreen> {
  @override
  void initState() {
    super.initState();
    // Wait 5 seconds, then navigate to the next page
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()), // 👈 change to your desired screen
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      showBackButton: false, // 👈 usually no back button on splash
      child: Center(
        child: Lottie.asset(
          'assets/lottie/Task completed check.json',
          width: 250,
          height: 250,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
