import 'dart:async';

import 'package:edupro/core/helpers/app_colors.dart';
import 'package:edupro/core/helpers/constants.dart';
import 'package:edupro/core/helpers/firebase_auth_helper.dart';
import 'package:edupro/core/helpers/hive_helper.dart';
import 'package:edupro/features/home/view/home_screen.dart';
import 'package:edupro/features/onboarding/view/onboarding_screen.dart';
import 'package:edupro/features/signin/signin_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    startTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Image.asset("$Constants.assets/splash_image.png", fit: .fill),
        ),
      ),
    );
  }

  // This starts the timer and returns the new target screen.
  Future<Timer> startTime() async {
    var duration = Duration(seconds: 5);
    return Timer(duration, route);
  }

  // Make the appropriate route.
  void route() async {
    if (await HiveHelper.enterOnboarding()) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => OnboardingScreen()),
      );
    } else {
      // IF the user is logged in and verified the email.
      if (await FirebaseAuth.instance.currentUser != null &&
          await FirebaseAuth.instance.currentUser!.emailVerified) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => HomeScreen()),
        );
      } else {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => SignInScreen()),
        );
      }
    }
  }
}
