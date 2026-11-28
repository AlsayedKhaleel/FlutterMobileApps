import 'package:dio/dio.dart' as DIO;
import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/enums/api_status_codes.dart';
import 'package:egrocery_plus/core/extensions/password_validation.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/helpers/hive_helper.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/core/widgets/custom_textfield.dart';
import 'package:egrocery_plus/features/auth/model/register_model.dart';
import 'package:egrocery_plus/features/main_shell_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart' as Routing;
import 'package:get/get.dart';

class RegisteredEmailScreen extends StatelessWidget {
  TextEditingController passwordController = TextEditingController();

  RegisteredEmailScreen({super.key});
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
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 35,
              ),
              child: Stack(
                alignment: .bottomCenter,
                children: [
                  Column(
                    mainAxisAlignment: .center,
                    crossAxisAlignment: .center,
                    children: [
                      SvgPicture.asset(
                        "${ConstValues.assetsRepo}/splash_en_password.svg",
                        fit: .cover,
                      ),
                      SizedBox(height: 50),
                      Column(
                        spacing: 10,
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "Enter the password",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .w600,
                              color: AppColors.blackNormal,
                            ),
                          ),
                          Text(
                            "It looks like you already have an account in this email. Please enter the password to proceed.",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: .w300,
                              color: AppColors.blackNormal,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 28),

                      CustomTextfield(
                        fieldController: passwordController,
                        fieldHintText: "Password",
                        fieldValidator: (password) =>
                            password?.isValidPassword(),
                        isPasswordField: true,
                        fieldPreIcon: Icon(Icons.lock),
                      ),
                      SizedBox(height: 35),
                      Row(
                        mainAxisAlignment: .start,
                        children: [
                          Text(
                            "Forget Password?",
                            style: TextStyle(
                              color: AppColors.tangoNormal,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  makeCustomButton(
                    btnLabel: "Next",
                    btnColor: AppColors.dailyplusGreen,
                    labelColor: AppColors.white,
                    btnIcon: Icon(Icons.arrow_forward, color: AppColors.white),
                    btnOnTap: () async {
                      String userEmail = await HiveHelper.getEmail();
                      String userPassword = passwordController.text.trim();

                      if (_formKey.currentState!.validate()) {
                        try {
                          // Now we have the email & password, check them using the API.
                          DIO.Response response = await ApiHelper.userLogin(
                            email: userEmail,
                            password: userPassword,
                          );

                          //Load the response into an object.
                          RegisterResponseModel userReturnResponse =
                              RegisterResponseModel.fromJson(response.data);

                          // This status_code and userReturnResponse are not the same,
                          //  The former is the communication status with the server.
                          //  The latter is the API operation status after the server responded.
                          if (response.statusCode !=
                              ApiStatusCodes.reachServerSuccess) {
                            Routing.Get.snackbar(
                              "Error",
                              "Can't reach the data.",
                              backgroundColor: AppColors.persimmonNormal,
                            );
                            // This user has an account on the app.
                          } else if (userReturnResponse.statusCode ==
                              ApiStatusCodes.successfulLogin) {
                            //! This is wrong, but this app for educational purposes.
                            HiveHelper.storePassword(userPassword);

                            //Store user's token and his ID to latter use.
                            HiveHelper.storeToken(
                              userReturnResponse.data!.token!,
                            );
                            // store user's id.
                            HiveHelper.storeUID(
                              userReturnResponse.data!.user!.id!,
                            );

                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    MainShellScreen(),
                              ),

                              (Route<dynamic> route) => false,
                            );
                          } else {
                            Routing.Get.snackbar(
                              "Failed",
                              userReturnResponse.message ?? "",
                              colorText: AppColors.white,
                              backgroundColor: AppColors.dailyplusGreen,
                            );
                          }
                        } catch (e) {
                          Get.snackbar(
                            "Oops!",
                            "Need an Internet connection to work.",
                            backgroundColor: AppColors.dailyplusGreen,
                            colorText: AppColors.white,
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
