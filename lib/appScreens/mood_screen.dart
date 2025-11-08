import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mental_app/widget/custom_scaffold_home.dart';

class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key}); //  keep const


  @override
  Widget build(BuildContext context) {
    return CustomScaffoldHome(
      showAppBar: true,
      showBackButton: true,
      showTitle: true,
      title: "Mood Section",
      showMenuButton: true,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Lottie.asset(
              'assets/lottie/MOOD.json',
              width: 500,
              height: 250,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(25, 25, 25, 25),
                      child: Text(
                        "Features",
                        style: const TextStyle(
                          fontSize: 35.0,
                          fontWeight: FontWeight.w900,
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