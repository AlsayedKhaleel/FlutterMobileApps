import 'package:edupro/core/extensions/email_validation.dart';
import 'package:edupro/core/helpers/firebase_auth_helper.dart';
import 'package:edupro/core/helpers/app_colors.dart';
import 'package:edupro/core/helpers/constants.dart';
import 'package:edupro/core/widgets/app_bar.dart';
import 'package:edupro/core/widgets/custom_button.dart';
import 'package:edupro/core/widgets/custom_textfield.dart';
import 'package:edupro/core/widgets/make_snack_bar.dart';
import 'package:edupro/features/signin/signin_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  TextEditingController emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: makeAppBar(
        label: "Reset Password",
        barLeading: Icon(Icons.arrow_back, color: AppColors.blackNormal),
        leadingOnTap: () {
          Navigator.of(context).pop();
        },
      ),
      body: SingleChildScrollView(
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 25.0, right: 25.0, top: 100),
            child: Column(
              mainAxisAlignment: .center,
              spacing: 40,
              children: [
                SvgPicture.asset("$Constants.assets/reset_password.svg"),

                Column(
                  spacing: 15,
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      "Email Here.",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: .bold,
                        color: AppColors.blackNormal,
                      ),
                    ),
                    Form(
                      key: _formKey,
                      child: CustomTextfield(
                        fieldHintText: "student@university.edu.eg",
                        isPasswordField: false,
                        fieldController: emailController,
                        fieldValidator: (email) {
                          if (email!.isEmpty) {
                            return "Insert your email";
                          } else {
                            return !email.isValidEmail()
                                ? "Invalid email"
                                : null;
                          }
                        },
                      ),
                    ),
                  ],
                ),
                makeCustomButton(
                  btnLabel: "Reset",
                  btnColor: AppColors.marinerNormal,
                  labelColor: AppColors.primaryColor,
                  btnOnTap: () async {
                    if (_formKey.currentState!.validate()) {
                      await FirebaseAuth.instance.sendPasswordResetEmail(
                        email: emailController.text.trim(),
                      );

                      // Confirm the user what happend.
                      makeSnackbar(
                        title: "Hint",
                        extra: "We sent you a password reset email.",
                      );

                      // take him to the signin screen.
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => SignInScreen()),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
  }
}
