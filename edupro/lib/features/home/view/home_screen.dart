import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edupro/core/extensions/name_validation.dart';
import 'package:edupro/core/helpers/app_colors.dart';
import 'package:edupro/core/helpers/constants.dart';
import 'package:edupro/core/widgets/alert_dialog.dart';
import 'package:edupro/core/widgets/app_bar.dart';
import 'package:edupro/core/widgets/custom_textfield.dart';
import 'package:edupro/core/widgets/dialog_buttons.dart';
import 'package:edupro/features/home/view/department_subjects.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  // This contains the departments.
  CollectionReference<Map<String, dynamic>> firestoreController =
      FirebaseFirestore.instance.collection("departments");
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoading = true;

  List<QueryDocumentSnapshot<Map<String, dynamic>>> departments = [];
  TextEditingController controller = TextEditingController();

  void fetchDepartments() async {
    QuerySnapshot<Map<String, dynamic>> temp = await widget.firestoreController
        .get();
    departments = temp.docs;
    print("===========================");
    print(departments);
    print("===========================");
    setState(() {
      _isLoading = false;
    });
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    fetchDepartments();
  }

  @override
  Widget build(BuildContext context) {
    // fetchDepartments();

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
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => DeptSubjectsScreen(
                                      firestoreController: widget
                                          .firestoreController
                                          .doc(departments[index].id)
                                          .collection("subjects"),
                                    ),
                                  ),
                                );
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
                                                .doc(departments[index].id)
                                                .delete();
                                            Navigator.of(context).pop();
                                            fetchDepartments();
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
                                      Text(departments[index]['name']),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          itemCount: departments.length,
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
              dialogTitle: "Insert Department Name",
              buttons: [
                makeDialogButton(
                  label: "Discard",
                  color: AppColors.textDanger,
                  onTap: () => Navigator.pop(context),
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
                      fetchDepartments();
                    } else {
                      Get.snackbar(
                        "Error",
                        "Invalid Department Name.",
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
                fieldValidator: null,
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

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.dispose();
  }
}

/*
subjects (Collection)
    - Math (Document)
        - name: "Math"
    lectures (Sub-Collection)
            - Lecture 1 (Document)
                - title: "Motion"
                - pdfUrl: "..."
                - videoUrl: "..."
*/
