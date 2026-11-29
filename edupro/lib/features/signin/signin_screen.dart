import 'package:edupro/core/extensions/email_validation.dart';
import 'package:edupro/core/extensions/password_validation.dart';
import 'package:edupro/core/helpers/app_colors.dart';
import 'package:edupro/core/helpers/constants.dart';
import 'package:edupro/core/widgets/app_bar.dart';
import 'package:edupro/core/widgets/custom_button.dart';
import 'package:edupro/core/widgets/custom_textfield.dart';
import 'package:edupro/core/widgets/make_snack_bar.dart';
import 'package:edupro/features/home/view/home_screen.dart';
import 'package:edupro/features/reset_password/reset_password_screen.dart';
import 'package:edupro/features/signup/signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: makeAppBar(
        label: "Sign In",
      ),
      body: SingleChildScrollView(
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 25),
              child: Column(
                mainAxisAlignment: .center,
                spacing: 30,
                children: [
                  SvgPicture.asset("$Constants.assets/insert_mail_password.svg"),

                  _makeField(
                    focus: true,
                    fieldLabel: "Email Here",
                    fieldPlaceholder: "student@university.edu.eg",
                    controller: emailController,
                    isPassword: false,
                    validator: (email) {
                      if (email!.isEmpty) {
                        return "Insert your email";
                      } else {
                        return !email.isValidEmail() ? "Invalid email" : null;
                      }
                    },
                  ),

                  _makeField(
                    fieldLabel: "Password",
                    fieldPlaceholder: "Password",
                    controller: passwordController,
                    isPassword: true,
                    validator: (password) {
                      if (!password!.isValidPassword()) {
                        return "Invalid Password";
                      }
                      return null;
                    },
                  ),

                  Row(
                    mainAxisAlignment: .end,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          // flush the fields.
                          emailController.clear();
                          passwordController.clear();

                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => ResetPasswordScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Reset Password?",
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.blackNormal,
                          ),
                        ),
                      ),
                    ],
                  ),

                  makeCustomButton(
                    btnLabel: "SIGN IN",
                    btnColor: AppColors.marinerNormal,
                    labelColor: AppColors.primaryColor,
                    btnOnTap: () async {
                      String email = emailController.text.trim();
                      String password = passwordController.text.trim();

                      if (_formKey.currentState!.validate()) {
                        try {
                          // Sign in the user.
                          final credentials = await FirebaseAuth.instance
                              .signInWithEmailAndPassword(
                                email: email,
                                password: password,
                              );

                          if (FirebaseAuth.instance.currentUser != null &&
                              FirebaseAuth
                                  .instance
                                  .currentUser!
                                  .emailVerified) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => HomeScreen(),
                              ),
                            );
                          } else {
                            makeSnackbar(
                              title: "Hint",
                              extra: "We sent you a verification email, check it out.",
                            );
                          }
                        } on FirebaseAuthException catch (e) {
                          makeSnackbar(
                            title: "Hint",
                            extra: "No user with that credentials.",
                          );
                        } catch (e) {
                          makeSnackbar(
                            title: "Hint",
                            extra: "Unexpected Error occured.",
                          );
                        }
                      }
                    },
                  ),

                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "Don't Have An Account? ",
                          style: TextStyle(
                            color: AppColors.blackNormal,
                            fontWeight: .w400,
                            fontSize: 13,
                          ),
                        ),
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // reset the controllers' content.
                              emailController.clear();
                              passwordController.clear();

                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => SignUpScreen(),
                                ),
                              );
                            },
                          text: "Sign Up Here",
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
      ),
    );
  }

  // Make both fields in this screen [password and email].
  Widget _makeField({
    required String fieldLabel,
    required String fieldPlaceholder,
    required bool isPassword,
    required String? Function(String?)? validator,
    required TextEditingController controller,
    bool? focus,
  }) {
    return Column(
      spacing: 17,
      crossAxisAlignment: .start,
      children: [
        Text(
          fieldLabel,
          style: TextStyle(
            fontSize: 15,
            fontWeight: .bold,
            color: AppColors.blackNormal,
          ),
        ),
        CustomTextfield(
          autoFocus: focus,
          fieldHintText: fieldPlaceholder,
          isPasswordField: isPassword,
          fieldController: controller,
          fieldValidator: validator,
        ),
      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}