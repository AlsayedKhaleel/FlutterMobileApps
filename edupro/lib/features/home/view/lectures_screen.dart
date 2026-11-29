import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edupro/core/helpers/app_colors.dart';
import 'package:edupro/core/helpers/constants.dart';
import 'package:edupro/core/widgets/alert_dialog.dart';
import 'package:edupro/core/widgets/app_bar.dart';
import 'package:edupro/core/widgets/dialog_buttons.dart';
import 'package:edupro/features/home/view/lecture_data.dart';
import 'package:flutter/material.dart';

class LecturesScreen extends StatefulWidget {
  CollectionReference<Map<String, dynamic>> firestoreController;
  LecturesScreen({super.key, required this.firestoreController});

  @override
  State<LecturesScreen> createState() => _SectionSubjectsScreenState();
}

class _SectionSubjectsScreenState extends State<LecturesScreen> {
  List<QueryDocumentSnapshot<Map<String, dynamic>>> lectures = [];
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = true;

  void fetchLectures() async {
    lectures = (await widget.firestoreController.get()).docs; // lectures.
    print("=========================================");
    print(lectures.length);
    print("=========================================");
    setState(() {
      _isLoading = false;
    });
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    fetchLectures();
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
                                // var file = await FilePicker.pickFile();

                                // if (file == null) return;

                                // print("=========================");
                                // print(file);
                                // print("=========================");

                                // var fileLink =
                                //     await SupabasePdfService.uploadPdf(file);
                                // print(
                                //   fileLink,
                                // ); //TODO: Store this in your document.

                                // // Store the pdf url.
                                // widget.firestoreController
                                //     .doc(lectures[index].id)
                                //     .set({
                                //       'lectureUrl': fileLink,
                                //     }, SetOptions(merge: true));

                                // Future<void> main() async {
                                //   // Pick a single file.
                                //   final PlatformFile? file = await FilePicker.pickFile();
                                //   if (file != null) {
                                //     print('Picked ${file.name} (${await file.length()} bytes).');
                                //   }

                                //   // Pick multiple files, filtered by extension.
                                //   final List<PlatformFile> images = await FilePicker.pickFiles(
                                //     type: FileType.custom,
                                //     allowedExtensions: ['png', 'jpg'],
                                //   );
                                //   print('Picked ${images.length} image(s).');

                                //   // Pick a directory.
                                //   final String? directoryPath = await FilePicker.getDirectoryPath();
                                //   print('Picked directory: $directoryPath');
                                // }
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
                                                .doc(lectures[index].id)
                                                .delete();
                                            Navigator.of(context).pop();
                                            fetchLectures();
                                            setState(() {});
                                          },
                                        ),
                                        makeDialogButton(
                                          label: " Edit ",
                                          color: Colors.green,
                                          onTap: () {
                                            Navigator.of(context).push(
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    AddLectureScreen(
                                                      lecName: lectures[index]['name'],
                                                      url: lectures[index]['videoUrl'],

                                                      firestoreController: widget
                                                          .firestoreController,
                                                    ),
                                              ),
                                            );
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
                                      Text(lectures[index]['name']),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          itemCount: lectures.length,
                        ),
                ],
              ),
            )
          : null,

      floatingActionButton: Form(
        key: _formKey,
        child: FloatingActionButton(
          onPressed: () async {
            await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => AddLectureScreen(
                  firestoreController: widget.firestoreController,
                ),
              ),
            );

            fetchLectures();
          },
          backgroundColor: AppColors.blackNormal,
          foregroundColor: Colors.white,
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}
