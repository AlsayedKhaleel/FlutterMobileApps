import 'package:dio/dio.dart';
import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/enums/api_status_codes.dart';
import 'package:egrocery_plus/core/extensions/password_validation.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/helpers/hive_helper.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/core/widgets/custom_textfield.dart';
import 'package:egrocery_plus/features/auth/model/register_model.dart';
import 'package:egrocery_plus/features/main_shell_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart' as Routing;
import 'package:get/get_core/src/get_main.dart';

class CreatePasswordScreen extends StatelessWidget {
  CreatePasswordScreen({super.key});
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: false,
      appBar: makeAppBar(
        label: "Choose a Password",
        barLeading: Icon(
          Icons.arrow_back,
          color: AppColors.blackNormal,
          size: 30,
        ),
        leadingOnTap: () {
          Navigator.pop(context);
        },
      ),
      body: makeBluralBackground(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30),
            child: Form(
              key: _formkey,
              child: Column(
                spacing: 18,
                children: [
                  Text(
                    "For the security & safety please choose a password.",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: .w300,
                      color: AppColors.blackNormal,
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40.0),
                    child: SvgPicture.asset(
                      "${ConstValues.assetsRepo}/choose_password_image.svg",
                      fit: .cover,
                    ),
                  ),

                  CustomTextfield(
                    fieldPreIcon: Icon(Icons.lock),
                    fieldHintText: "Password",
                    isPasswordField: true,
                    fieldController: passwordController,
                    fieldValidator: (password) => password?.isValidPassword(),
                  ),
                  CustomTextfield(
                    fieldPreIcon: Icon(Icons.lock),
                    fieldHintText: "Confirm Password",
                    isPasswordField: true,
                    fieldController: confirmPasswordController,
                    fieldValidator: (password) => password?.isValidPassword(),
                  ),

                  Spacer(),
                  makeCustomButton(
                    btnLabel: "Finish, Good to go",
                    btnColor: AppColors.dailyplusGreen,
                    labelColor: AppColors.white,
                    btnOnTap: () async {
                      String userEmail = await HiveHelper.getEmail();
                      String userFullname = await HiveHelper.getFullname();
                      String userPassword = passwordController.text.trim();

                      // User entered a new valid email.
                      if (_formkey.currentState!.validate() &&
                          passwordController.text ==
                              confirmPasswordController.text) {
                        try {
                          //Register this user on the system using 'register API'.
                          Response response = await ApiHelper.userRegister(
                            email: userEmail,
                            password: userPassword,
                            name: userFullname,
                          );

                          //! If there is an internet communication and the client reached the server and got a response back.
                          if (response.statusCode ==
                              ApiStatusCodes.reachServerSuccess) {
                            RegisterResponseModel registerResponseModel =
                                RegisterResponseModel.fromJson(response.data);

                            if (registerResponseModel.statusCode ==
                                ApiStatusCodes.successfulRegistration) {
                              // Store user's needed data.
                              HiveHelper.storeEmail(userEmail);
                              HiveHelper.storeUID(
                                registerResponseModel.data!.user!.id ?? 1,
                              );
                              HiveHelper.storeToken(
                                registerResponseModel.data!.token!,
                              );

                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) => MainShellScreen(),
                                ),
                                (Route<dynamic> route) => false,
                              );
                            } else {
                              Get.snackbar(
                                'Error',
                                registerResponseModel.message ?? "",
                                backgroundColor: AppColors.dailyplusGreen,
                                colorText: AppColors.white,
                              );
                            }
                          }
                        } on DioException catch (e) {
                          Get.snackbar(
                            "Oops!",
                            "Need an Internet connection.",
                            backgroundColor: AppColors.dailyplusGreen,
                            colorText: AppColors.white,
                          );
                        }
                      } else {
                        Get.snackbar(
                          "Oops!",
                          "Passwords MUST be the same.",
                          backgroundColor: AppColors.dailyplusGreen,
                          colorText: AppColors.white,
                        );
                      }
                    },
                    btnIcon: Icon(Icons.arrow_forward, color: AppColors.white),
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
