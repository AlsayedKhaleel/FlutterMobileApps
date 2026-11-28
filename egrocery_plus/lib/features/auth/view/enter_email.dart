import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/extensions/email_validation.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/helpers/hive_helper.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/core/widgets/custom_textfield.dart';
import 'package:egrocery_plus/features/auth/view/new_registration.dart';
import 'package:egrocery_plus/features/auth/view/registered_email.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MailSignInScreen extends StatelessWidget {
  MailSignInScreen({super.key});
  TextEditingController emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.white,
      body: makeBluralBackground(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
              child: Stack(
                alignment: .bottomCenter,
                children: [
                  Column(
                    spacing: 30,
                    mainAxisAlignment: .center,
                    crossAxisAlignment: .center,
                    children: [
                      SvgPicture.asset(
                        "${ConstValues.assetsRepo}/splash_en_mail.svg",
                        fit: .fitWidth,
                      ),

                      Column(
                        crossAxisAlignment: .start,
                        spacing: 20,
                        children: [
                          Text(
                            "Enter Your Email address",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .w600,
                              color: AppColors.blackNormal,
                            ),
                          ),
                          Text(
                            "We need to verify you. Please enter your email for verification.",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .w300,
                              color: AppColors.blackNormal,
                            ),
                          ),
                        ],
                      ),
                      CustomTextfield(
                        fieldController: emailController,
                        fieldHintText: "Email Address",
                        fieldValidator: (email) => email?.isValidEmail(),
                        isPasswordField: false,
                        fieldPreIcon: Icon(Icons.email),
                      ),
                    ],
                  ),

                  makeCustomButton(
                    btnLabel: "Next",
                    btnColor: AppColors.dailyplusGreen,
                    labelColor: AppColors.white,
                    btnIcon: Icon(Icons.arrow_forward, color: AppColors.white),
                    btnOnTap: () {
                      String email = emailController.text.trim();

                      // IF the user entered a valid email.
                      if (_formKey.currentState!.validate()) {
                        HiveHelper.storeEmail(email); // store user's email.

                        // check either this email is known for us, or it is new.
                        if (HiveHelper.isKnownEmail(email)) {
                          // If it is known, we will take the password.
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RegisteredEmailScreen(),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NewRegistrationScreen(),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
