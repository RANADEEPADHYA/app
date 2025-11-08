import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mental_app/appScreens/enter_account_splash_screen.dart';
import 'package:mental_app/screens/forgot_password.dart';
import 'package:mental_app/screens/sign_up_screen.dart';
import 'package:mental_app/screens/welcome_screen.dart';
import '../widget/custom_scaffold_fade.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formSignInKey = GlobalKey<FormState>();
  bool rememberPassword = true;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      showBackButton: true,
      previousScreen: WelcomeScreen(),
      child: SafeArea(
        child: Column(
          children: [
            //  Lottie Animation (Fixed)
            Lottie.asset(
              'assets/lottie/Cute Tiger.json',
              width: 250,
              height: 250,
              fit: BoxFit.contain,
            ),
            //  White Container (Static header + Scrollable content below)
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40.0),
                    topRight: Radius.circular(40.0),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 30),

                    //  Fixed “Welcome Back” text
                    Text(
                      'Welcome back',
                      style: TextStyle(
                        fontSize: 35.0,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFF1A73E8),
                      ),
                    ),

                    const SizedBox(height: 10),

                    //  Scroll starts HERE
                    Expanded(
                      child: SingleChildScrollView(
                        keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                        padding: const EdgeInsets.fromLTRB(25.0, 20.0, 25.0, 40.0),
                        child: Form(
                          key: _formSignInKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [

                              // Email
                              TextFormField(
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter Email';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  label: const Text(
                                    'Email',
                                    style: TextStyle(color: Colors.black), // Label color
                                  ),
                                  hintText: 'Enter Email',
                                  hintStyle: const TextStyle(color: Colors.black26),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: const BorderSide(color: Colors.black45, width: 1),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: const BorderSide(color: Colors.black, width: 1),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 25.0),

                              // Password
                              TextFormField(
                                obscureText: true,
                                obscuringCharacter: '*',
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter Password';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  label: const Text(
                                    'Password',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                  hintText: 'Enter Password',
                                  hintStyle: const TextStyle(color: Colors.black26),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: const BorderSide(color: Colors.black45, width: 1),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: const BorderSide(color: Colors.black, width: 1),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 50.0),

                              // Check-box + Remember me + Forgot password
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Checkbox(
                                        value: rememberPassword,
                                        onChanged: (bool? value) {
                                          setState(() {
                                            rememberPassword = value!;
                                          });
                                        },
                                        activeColor: const Color(0xFF1A73E8),
                                        checkColor: Colors.white,
                                      ),
                                      const Text(
                                        'Remember me',
                                        style:
                                        TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(() => const ForgotPasswordScreen(), transition: Transition.fade, duration: Duration(milliseconds: 300));
                                    },
                                    child: const Text(
                                      'Forgot password?',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF1A73E8),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 7.0),

                              // Sign In button
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF1A73E8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    elevation: 0,
                                  ),
                                  onPressed: () {
                                    if ((_formSignInKey.currentState?.validate() ?? false) && rememberPassword) {
                                      // Show GetX snackbar
                                      Get.snackbar(
                                        'Processing',
                                        'Signing you in...',
                                        snackPosition: SnackPosition.BOTTOM,
                                        backgroundColor: Colors.amber,
                                        colorText: Colors.black,
                                        margin: const EdgeInsets.all(12),
                                        borderRadius: 12,
                                        duration: const Duration(seconds: 1),
                                        animationDuration: const Duration(milliseconds: 300),
                                      );

                                      // Small delay for animation then navigate
                                      Future.delayed(const Duration(milliseconds: 700), () {
                                        Get.to(
                                              () => const EnterAccountSplashScreen(),
                                          transition: Transition.fade,
                                          duration: const Duration(milliseconds: 300),
                                        );
                                      });
                                    } else if (!rememberPassword) {
                                      Get.snackbar(
                                        'Alert',
                                        'Please agree to the processing of personal data',
                                        snackPosition: SnackPosition.BOTTOM,
                                        backgroundColor: Colors.red.shade100,
                                        colorText: Colors.black,
                                        margin: const EdgeInsets.all(12),
                                        borderRadius: 12,
                                        duration: const Duration(seconds: 2),
                                      );
                                    }
                                  },
                                  child: const Text(
                                    'Sign in',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 30.0),

                              // Divider
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 10.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Divider(
                                        thickness: 1.5,
                                        color: Colors.black54.withValues(alpha: 0.5),
                                      ),
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                      child: Text(
                                        'Sign in with',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Divider(
                                        thickness: 1.5,
                                        color: Colors.black54.withValues(alpha: 0.5),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 40.0),

                              // Social login icons
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Image.asset(
                                      'assets/images/facebook_logo.png',
                                      height: 30,
                                      width: 30
                                  ),
                                  Image.asset(
                                      'assets/images/google_logo.png',
                                      height: 30,
                                      width: 30
                                  ),
                                  Image.asset(
                                      'assets/images/twitter_logo.png',
                                      height: 30,
                                      width: 30
                                  ),
                                  Image.asset(
                                      'assets/images/apple_logo.png',
                                      height: 30,
                                      width: 30
                                  ),
                                ],
                              ),
                              const SizedBox(height: 40.0),

                              // Sign up option
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text(
                                    "Don't have an account? ",
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      Get.to(() => const SignUpScreen(), transition: Transition.fade, duration: Duration(milliseconds: 300));
                                    },
                                    child: const Text(
                                      '   Sign up',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF1A73E8),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 60.0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
