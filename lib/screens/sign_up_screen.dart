import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mental_app/screens/sign_in_screen.dart';
import 'package:mental_app/screens/welcome_screen.dart';
import '../appScreens/enter_account_splash_screen.dart';
import '../widget/custom_scaffold_fade.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formSignupKey = GlobalKey<FormState>();
  bool agreePersonalData = true;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      showBackButton: true,
      previousScreen: WelcomeScreen(),
      child: Column(
        children: [
          //  Lottie animation outside the form
          Lottie.asset(
            'assets/lottie/Tourists by car.json',
            width: 250,
            height: 250,
            fit: BoxFit.contain,
          ),

          const SizedBox(height: 10),

          //  Main form container
          Expanded(
            flex: 7,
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),
                  //  Fixed title
                  Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 35.0,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF1A73E8),
                    ),
                  ),
                  const SizedBox(height: 10.0),

                  //  Scrollable content after title
                  Expanded(
                    child: SingleChildScrollView(
                      keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.fromLTRB(25.0, 20.0, 25.0, 40.0),
                      child: Form(
                        key: _formSignupKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [

                            // Full Name
                            TextFormField(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter Full name';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                label: const Text(
                                    'Full Name',
                                  style: TextStyle(color: Colors.black),
                                ),
                                hintText: 'Enter Full Name',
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
                                    style: TextStyle(color: Colors.black),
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

                            // Check-box + I agree to the processing
                            Row(
                              children: [
                                Checkbox(
                                  value: agreePersonalData,
                                  onChanged: (bool? value) {
                                    setState(() {
                                      agreePersonalData = value!;
                                    });
                                  },
                                  activeColor: Colors.blueAccent,
                                  checkColor: Colors.white,
                                ),
                                const Text(
                                  'I agree to the processing of ',
                                  style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.black87
                                  ),
                                ),
                                Text(
                                  'Personal Data',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 7.0),

                            // Sign Up button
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
                                  if (_formSignupKey.currentState!.validate() &&
                                      agreePersonalData) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Processing Data')),
                                    );
                                    // ✅ Navigate to the next screen (replace with your actual screen)
                                    Get.to(() => const EnterAccountSplashScreen(),
                                      transition: Transition.fade, // smooth transition
                                      duration: const Duration(milliseconds: 300),
                                    );
                                  } else if (!agreePersonalData) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Please agree to the processing of personal data',
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: const Text(
                                  'Sign up',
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
                                      'Sign up with',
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

                            // Social Media logos
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Image.asset('assets/images/facebook_logo.png',
                                    height: 30, width: 30),
                                Image.asset('assets/images/google_logo.png',
                                    height: 30, width: 30),
                                Image.asset('assets/images/twitter_logo.png',
                                    height: 30, width: 30),
                                Image.asset('assets/images/apple_logo.png',
                                    height: 30, width: 30),
                              ],
                            ),
                            const SizedBox(height: 40.0),

                            // text + Sign-in bottom
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'Already have an account? ',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.to(() => const SignInScreen(), transition: Transition.fade, duration: Duration(milliseconds: 300));
                                  },
                                  child: Text(
                                    '  Sign in',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF1A73E8),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 60),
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
    );
  }
}