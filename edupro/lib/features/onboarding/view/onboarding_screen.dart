import 'package:edupro/core/helpers/app_colors.dart';
import 'package:edupro/core/helpers/constants.dart';
import 'package:edupro/core/helpers/hive_helper.dart';
import 'package:edupro/core/widgets/custom_button.dart';
import 'package:edupro/features/onboarding/constants/onboarding_constants.dart';
import 'package:edupro/features/signin/signin_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int componentIndx = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          child: Column(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              // Image, heading, and the label description.
              SvgPicture.asset(
                "$Constants.assets/onboarding_$componentIndx.svg",
                fit: .cover,
              ),
              SizedBox(height: 80),
              Column(
                spacing: 20,
                children: [
                  Text(
                    onboardingLabels[componentIndx],
                    textAlign: .center,
                    style: TextStyle(
                      fontSize: 24,
                      color: AppColors.blackNormal,
                      fontWeight: .bold,
                    ),
                  ),
                  Text(
                    onboardingSubtexts[componentIndx],
                    textAlign: .center,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.blackNormal,
                    ),
                  ),
                  SvgPicture.asset(
                    "$Constants.assets/progress_$componentIndx.svg",
                    fit: .cover,
                  ),
                ],
              ),
              SizedBox(height: 60),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 80.0),
                child: Column(
                  spacing: 15,
                  children: [
                    makeCustomButton(
                      btnLabel: "CONTINUE",
                      btnColor: AppColors.marinerNormal,
                      labelColor: AppColors.primaryColor,
                      btnOnTap: () {
                        if (componentIndx < onboardingLength) {
                          componentIndx++;
                        }
                        // Don't enter onboarding again.
                        if (componentIndx >= onboardingLength) {
                          HiveHelper.skipOnboardingScreen();

                          // Move to the SignIn screen.
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => SignInScreen(),
                            ),
                          );
                        } else {
                          setState(() {});
                        }
                      },
                    ),
                    makeCustomButton(
                      btnLabel: "SKIP",
                      btnColor: AppColors.primaryColor,
                      labelColor: AppColors.blackNormal,
                      btnOnTap: () {
                        // the user skipped it.
                        HiveHelper.skipOnboardingScreen();

                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => SignInScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
