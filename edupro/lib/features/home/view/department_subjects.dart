import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edupro/core/extensions/name_validation.dart';
import 'package:edupro/core/helpers/app_colors.dart';
import 'package:edupro/core/helpers/constants.dart';
import 'package:edupro/core/widgets/alert_dialog.dart';
import 'package:edupro/core/widgets/app_bar.dart';
import 'package:edupro/core/widgets/custom_textfield.dart';
import 'package:edupro/core/widgets/dialog_buttons.dart';
import 'package:edupro/features/home/view/lectures_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeptSubjectsScreen extends StatefulWidget {
  CollectionReference<Map<String, dynamic>> firestoreController;

  DeptSubjectsScreen({super.key, required this.firestoreController});

  @override
  State<DeptSubjectsScreen> createState() => _SectionSubjectsScreenState();
}

class _SectionSubjectsScreenState extends State<DeptSubjectsScreen> {
  List<QueryDocumentSnapshot<Map<String, dynamic>>> subjects = [];
  TextEditingController controller = TextEditingController();
  bool _isLoading = true;

  void fetchSubjects() async {
    subjects = (await widget.firestoreController.get()).docs;
    print("=========================================");
    print(subjects.length);
    print("=========================================");
    setState(() {
      _isLoading = false;
    });
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    fetchSubjects();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: makeAppBar(label: ""),
      backgroundColor: AppColors.primaryColor,
      body: mounted
          ? Center(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    "Welcome, Alsayed",
                    style: TextStyle(
                      color: AppColors.marinerNormal,
                      fontSize: 20,
                      fontWeight: .bold,
                    ),
                  ),

                  _isLoading
                      ? Expanded(
                          child: Center(
                            child: CircularProgressIndicator(
                              color: AppColors.marinerNormal,
                            ),
                          ),
                        )
                      : GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisExtent: 260,
                              ),
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () async {
                                await Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => LecturesScreen(
                                      //TODO: Add department name here.
                                      firestoreController: widget
                                          .firestoreController
                                          .doc(subjects[index].id)
                                          .collection("lectures"),
                                    ),
                                  ),
                                );
                                fetchSubjects();
                              },
                              onLongPress: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return makeAlertDialog(
                                      dialogTitle: "Choose The Action",
                                      buttons: [
                                        makeDialogButton(
                                          label: "Delete",
                                          color: Colors.red,
                                          onTap: () async {
                                            await widget.firestoreController
                                                .doc(subjects[index].id)
                                                .delete();
                                            Navigator.of(context).pop();
                                            fetchSubjects();
                                            setState(() {});
                                          },
                                        ),
                                        makeDialogButton(
                                          label: " Edit ",
                                          color: Colors.green,
                                          onTap: () {
                                            print("========Edit");
                                          },
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              child: Card(
                                color: AppColors.primaryColor,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Image.asset("$Constants.assets/dept.jpg"),
                                      Text(subjects[index]['name']),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          itemCount: subjects.length,
                        ),
                ],
              ),
            )
          : null,

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          showDialog(
            context: context,
            builder: (context) => makeAlertDialog(
              dialogTitle: "Insert Subject Name",
              buttons: [
                makeDialogButton(
                  label: "Discard",
                  color: AppColors.textDanger,
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                makeDialogButton(
                  label: "Create",
                  color: AppColors.textSafe,
                  onTap: () async {
                    if (controller.text.isValidName()) {
                      await widget.firestoreController.doc(controller.text).set(
                        {"name": controller.text},
                      );

                      Navigator.of(context).pop();
                      // fetchSubjects();
                      fetchSubjects();
                    } else {
                      Get.snackbar(
                        "Error",
                        "Invalid Subject Name.",
                        backgroundColor: AppColors.textDanger,
                        colorText: AppColors.primaryColor,
                      );
                    }
                  },
                ),
              ],
              dialogContent: CustomTextfield(
                fieldHintText: "",
                isPasswordField: false,
                fieldController: controller,
                fieldValidator: (v) {
                  return v!.isEmpty ? "Need a name" : null;
                },
              ),
            ),
          );
          controller.clear();
        },
        backgroundColor: AppColors.blackNormal,
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
      ),
    );
  }
}
