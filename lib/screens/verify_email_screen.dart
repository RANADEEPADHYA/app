import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:mental_app/screens/forgot_password.dart';
import 'package:mental_app/widget/custom_scaffold_left_to_right.dart';
import 'create_new_password_screen.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final _codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CustomScaffoldLtoR(
      showBackButton: true,
      previousScreen: ForgotPasswordScreen(),
      child: Column(
        children: [

          //  Lottie animation outside the form
          Lottie.asset(
            'assets/lottie/Contact us.json',
            width: 250,
            height: 250,
            fit: BoxFit.contain,
          ),

          //  Scrollable content after title
          Expanded(
            flex: 7,
            child: Container(
              padding: const EdgeInsets.fromLTRB(25.0, 50.0, 25.0, 20.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
              ),
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [

                    // Icon
                    const Icon(Icons.email_outlined,
                      size: 100,
                      color: Color(0xFF1A73E8),
                    ),
                    const SizedBox(height: 20),

                    // text
                    const Text(
                      'Verify Your Email',
                      style: TextStyle(
                        fontSize: 35.0,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // text
                    const Text(
                      'Please enter the 4-digit code sent to your email.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Enter the code from the mail
                    TextField(
                      controller: _codeController,
                      keyboardType: TextInputType.number,
                      maxLength: 4,
                      textAlign: TextAlign.center,
                      decoration: InputDecoration(
                        hintText: 'Enter code',
                        counterText: '',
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
                    const SizedBox(height: 10),

                    // Get the text RESEND bottom
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'Resend Code',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF1A73E8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Get the SEND bottom
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A73E8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          if (_codeController.text.length == 4) {
                            Get.to(() => const CreateNewPasswordScreen(), transition: Transition.rightToLeftWithFade, duration: Duration(milliseconds: 300));
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'Please enter a valid 4-digit code',

                                ),
                              ),
                            );
                          }
                        },
                        child: const Text(
                          'Verify',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
