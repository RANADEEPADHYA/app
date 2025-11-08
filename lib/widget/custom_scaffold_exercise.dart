import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomScaffoldLtoR extends StatelessWidget {
  final Widget? child;
  final bool showBackButton;
  final Widget? previousScreen; //  new parameter

  const CustomScaffoldLtoR({
    super.key,
    this.child,
    this.showBackButton = false,
    this.previousScreen, //default: no back button
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Image.asset(
            'assets/lottie/Meditation - Work Stress Relief.json',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          SafeArea(
            child: Stack(
              children: [
                if (showBackButton)
                  Positioned(
                    top: 20,
                    left: 10,
                    child: GestureDetector(
                      onTap: () {
                        if (previousScreen != null) {
                          Get.to(
                            previousScreen!,
                            transition: Transition.leftToRightWithFade,
                          );
                        } else {
                          Navigator.pop(context);
                        }
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                          SizedBox(width: 4),
                          Text(
                            "Back",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                SafeArea(child: child!),
              ],
            ),
          ),
        ],
      ),
    );
  }
}