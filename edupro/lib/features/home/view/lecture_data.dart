import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edupro/core/extensions/name_validation.dart';
import 'package:edupro/core/helpers/app_colors.dart';
import 'package:edupro/core/helpers/server_upload.dart';
import 'package:edupro/core/widgets/app_bar.dart';
import 'package:edupro/core/widgets/custom_button.dart';
import 'package:edupro/core/widgets/custom_textfield.dart';
import 'package:edupro/core/widgets/make_snack_bar.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// Let’s get you started. Create your account in under a minute.
class AddLectureScreen extends StatefulWidget {
  CollectionReference<Map<String, dynamic>> firestoreController;
  String? lecName;
  String? url;
  AddLectureScreen({super.key, required this.firestoreController, this.lecName, this.url});

  @override
  State<AddLectureScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<AddLectureScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController urlController = TextEditingController();
  PlatformFile? attachement;


  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nameController.text = widget.lecName ?? "";
    urlController.text = widget.url ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: makeAppBar(label: "Lectures"),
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
                  label: "Lecture Name",
                  controller: nameController,
                  validator: (name) =>
                      name!.isValidName() ? null : "Invalid name",
                ),
                _makeSignInField(
                  passwordField: false,
                  label: "Video URL",
                  controller: urlController,
                  validator: null,
                ),

                makeCustomButton(
                  btnLabel: 'Add an Attachement',
                  btnColor: AppColors.marinerNormal,
                  labelColor: AppColors.primaryColor,
                  btnOnTap: () async {
                    attachement = await FilePicker.pickFile();
                  },
                ),

                // TODO: You got an error, in edit, you need the old name.
                // TODO: I think an independent screen will be fine.
                makeCustomButton(
                  btnLabel: "Save Lecture",
                  btnColor: AppColors.marinerNormal,
                  labelColor: AppColors.primaryColor,
                  btnOnTap: () async {
                    String url = urlController.text.trim();
                    String name = nameController.text.trim();

                    // if the from's fields got valid data.
                    if (_formKey.currentState!.validate() &&
                        attachement != null) {
                      try {
                        print("=========================");
                        print(attachement);
                        print("=========================");

                        var fileLink = await SupabasePdfService.uploadPdf(
                          attachement!,
                        );
                        print(fileLink); //TODO: Store this in your document.

                        await widget.firestoreController.doc(name).set({
                          "name": name,
                          "urlController": url,
                          'lectureUrl': fileLink,
                        }, SetOptions(merge: true));

                        makeSnackbar(
                          title: 'Hint',
                          extra: 'Lecture Added Successfuly',
                        );
                        // Store student's department.

                        // take him to the signin screen.
                        Navigator.of(context).pop();
                      } catch (e) {
                        makeSnackbar(title: "Error", extra: e.toString());
                      }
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
    urlController.dispose();
  }
}
