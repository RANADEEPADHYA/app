import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mental_app/screens/sign_in_screen.dart';
import 'package:mental_app/screens/sign_up_screen.dart';
import '../widget/custom_scaffold_fade.dart';
import '../widget/welcome_bottom.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        children: [
          Flexible(
            flex: 7,
            child: Container(
              padding: const EdgeInsets.symmetric(
                vertical: 0,
                horizontal: 40.0,
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 50),

                    // text
                    const Text(
                      'Welcome!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 37,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF000080),
                      ),
                    ),
                    const SizedBox(height: 5),
                    // text
                    const Text(
                      'to',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w900,
                          color: Color(0xFF000080),
                      ),
                    ),
                    const SizedBox(height: 5),

                    // Your Lottie animation goes here
                    Lottie.asset(
                      'assets/lottie/slash_animation.json',
                      width: 300,
                      height: 300,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 5),

                    // text
                    const Text(
                      'Mind Mate',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 50.0,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF000080),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // text
                    const Text(
                      'Enter personal details to your employee account',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0D47A1),
                      ),
                    ),
                    const SizedBox(height: 70),
                  ],
                ),
              )
            )
          ),
          Flexible(
            flex: 1,
            child: Align(
              alignment: Alignment.bottomRight,
              child: Row(
                children: [
                  Expanded(
                    // Sign-in
                    child: WelcomeButton(
                      buttonText: 'Sign in',
                      onTap: () {
                        Get.to(() => const SignInScreen(), transition: Transition.fade, duration: Duration(milliseconds: 300));
                      },
                      color: Colors.indigo,
                      textColor: Colors.white,
                      isRight: true,
                    ),
                  ),
                  Expanded(
                    // Sign-up
                    child: WelcomeButton(
                      buttonText: 'Sign up',
                      onTap: () {
                        Get.to(() => const SignUpScreen(), transition: Transition.fade, duration: Duration(milliseconds: 300));
                      },
                      color: Colors.white,
                      textColor: Colors.indigo,
                      isRight: false,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}