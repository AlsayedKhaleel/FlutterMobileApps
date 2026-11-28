import 'dart:async';
import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/features/auth/view/enter_email.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<SplashScreen> {
  // This starts the timer and returns the new target screen.
  Future<Timer> startTime() async {
    var duration = Duration(seconds: 5);
    return Timer(duration, route);
  }

  // Make the appropriate route.
  void route() async {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => MailSignInScreen()),
    );
  }

  @override
  void initState() {
    super.initState();
    startTime();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: makeBluralBackground(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            SvgPicture.asset("${ConstValues.assetsRepo}/splash_image.svg"),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 22.0),
              child: Text(
                "Grocery Plus",
                style: TextStyle(
                  fontWeight: .w600,
                  fontSize: 25,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
