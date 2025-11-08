import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomScaffoldLtoR extends StatelessWidget {
  final Widget? child;
  final bool showBackButton;
  final Widget? previousScreen; // 👈 new parameter

  const CustomScaffoldLtoR({
    super.key,
    this.child,
    this.showBackButton = false,
    this.previousScreen, // 👈 default: no back button
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Image.asset(
            'assets/images/wallpaper.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          SafeArea(
            child: Stack(
              children: [
                if (showBackButton)
                  Positioned(
                    top: 15,
                    left: 15,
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
                        children:[
                          Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                            size: 22,
                            shadows: [
                              Shadow(
                                color: Colors.blue.shade900,
                                offset: Offset(1, 1),
                                blurRadius: 2,
                              ),
                            ],
                          ),
                          SizedBox(width: 2),
                          Text(
                            "Back",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              shadows: [
                                Shadow(
                                  color: Colors.blue.shade900,
                                  offset: Offset(1, 1),
                                  blurRadius: 2,
                                ),
                              ],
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