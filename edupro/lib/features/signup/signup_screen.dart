import 'package:edupro/core/extensions/email_validation.dart';
import 'package:edupro/core/extensions/name_validation.dart';
import 'package:edupro/core/extensions/password_validation.dart';
import 'package:edupro/core/helpers/app_colors.dart';
import 'package:edupro/core/helpers/firebase_auth_helper.dart';
import 'package:edupro/core/helpers/hive_helper.dart';
import 'package:edupro/core/widgets/app_bar.dart';
import 'package:edupro/core/widgets/custom_button.dart';
import 'package:edupro/core/widgets/custom_textfield.dart';
import 'package:edupro/core/widgets/make_snack_bar.dart';
import 'package:edupro/features/signin/signin_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

// Let’s get you started. Create your account in under a minute.
class SignUpScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dptController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: makeAppBar(label: "Sign Up"),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
            child: Column(
              spacing: 30,
              children: [
                _makeSignInField(
                  passwordField: false,
                  label: "Full Name",
                  controller: nameController,
                  validator: (name) =>
                      name!.isValidName() ? null : "Invalid name",
                ),
                _makeSignInField(
                  passwordField: false,
                  label: "Email Here",
                  controller: emailController,
                  validator: (email) {
                    if (email!.isEmpty) {
                      return "Insert your email";
                    } else {
                      return !email.isValidEmail() ? "Invalid email" : null;
                    }
                  },
                ),
                _makeSignInField(
                  passwordField: false,
                  label: "Department",
                  controller: dptController,
                  validator: (department) =>
                      !department!.isValidName() ? "Invalid department" : null,
                ),
                _makeSignInField(
                  passwordField: true,
                  label: "Password",
                  controller: passwordController,
                  validator: (password) =>
                      !password!.isValidPassword() ? "Invalid password" : null,
                ),
                _makeSignInField(
                  passwordField: true,
                  label: "Confirm Password",
                  controller: confirmPasswordController,
                  validator: (password) =>
                      !password!.isValidPassword() ? "Invalid password" : null,
                ),

                makeCustomButton(
                  btnLabel: "SIGN UP",
                  btnColor: AppColors.marinerNormal,
                  labelColor: AppColors.primaryColor,
                  btnOnTap: () async {
                    String email = emailController.text.trim();
                    String password = passwordController.text.trim();
                    String cpassword = confirmPasswordController.text.trim();
                    String name = nameController.text.trim();

                    // if the from's fields got valid data.
                    if (_formKey.currentState!.validate() &&
                        password == cpassword) {
                      try {
                        await FirebaseAuth.instance
                            .createUserWithEmailAndPassword(
                              email: email,
                              password: password,
                            );

                        // 1st, change the user's display name default value.
                        await FirebaseAuth.instance.currentUser
                            ?.updateDisplayName(name);

                        // then, send a verification email with this language locale.
                        await FirebaseAuth.instance.currentUser!
                            .sendEmailVerification();

                        makeSnackbar(
                          title: 'Hint',
                          extra:
                              'We sent you a verification email, check it out!',
                        );
                        // Store student's department.
                        HiveHelper.storeDepartment(dptController.text.trim());

                        // take him to the signin screen.
                        Navigator.of(context).pop();
                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'email-already-in-use') {
                          makeSnackbar(
                            title: "Error",
                            extra: "The account already exists for that email.",
                          );
                        }
                      }
                    } else if (password != cpassword) {
                      makeSnackbar(
                        title: "Error",
                        extra: "Both passwords should be the same.",
                      );
                    }
                  },
                ),

                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "Already Have An Account? ",
                        style: TextStyle(
                          color: AppColors.blackNormal,
                          fontWeight: .w400,
                          fontSize: 13,
                        ),
                      ),
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            // Take the user to the signin screen.
                            Navigator.of(context).pop();
                          },
                        text: "Sign In Here",
                        style: TextStyle(
                          color: AppColors.marinerNormal,
                          fontWeight: .bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _makeSignInField({
    required String label,
    required TextEditingController controller,
    required bool passwordField,
    String? Function(String? v)? validator,
  }) {
    return Column(
      crossAxisAlignment: .start,
      spacing: 15,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: .bold,
            color: AppColors.blackNormal,
          ),
        ),
        CustomTextfield(
          fieldHintText: label,
          isPasswordField: passwordField,
          fieldController: controller,
          fieldValidator: validator,
        ),
      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    dptController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
