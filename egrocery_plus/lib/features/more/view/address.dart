import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/helpers/hive_helper.dart';
import 'package:egrocery_plus/core/widgets/alert_dialog.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/core/widgets/dialog_buttons.dart';
import 'package:flutter/material.dart';

class MyAddressses extends StatefulWidget {
  const MyAddressses({super.key});

  @override
  State<MyAddressses> createState() => _MyAddresssesState();
}

class _MyAddresssesState extends State<MyAddressses> {
  List<Map<String, dynamic>> locations = [];
  bool isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadLocations();
  }

  void loadLocations() async {
    locations = List<Map<String, dynamic>>.from(
      await HiveHelper.getLocations(),
    );
    print("==================================");
    print(locations);
    print("==================================");
    if (mounted) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: makeAppBar(
        label: "My Addresses",
        barLeading: Icon(Icons.arrow_back),
        leadingOnTap: () => Navigator.of(context).pop(),
      ),

      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.only(bottom: 15.0, left: 10, right: 10),
              child: Column(
                children: [
                  ListView.separated(
                    shrinkWrap: true,
                    itemCount: locations.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      child: Row(
                        mainAxisAlignment: .spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment: .start,
                            spacing: 10,
                            children: [
                              Text(
                                locations[index]['label'] ?? "",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: .bold,
                                  color: AppColors.blackNormal,
                                ),
                              ),
                              Text(
                                locations[index]['location'] ?? "",
                                style: TextStyle(
                                  overflow: .ellipsis,
                                  fontSize: 20,
                                  color: AppColors.blackNormal,
                                  fontWeight: .w500,
                                ),
                              ),
                            ],
                          ),

                          CircleAvatar(
                            backgroundColor: AppColors.tangoNormal,
                            child: Icon(Icons.edit, color: AppColors.white),
                          ),

                          GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (context) => makeAlertDialog(
                                  dialogContent: null,
                                  dialogTitle: "Delete This Location?",
                                  dialogActions: [
                                    makeDialogButton(
                                      "Cancel",
                                      AppColors.dailyplusGreen,
                                      () => Navigator.of(context).pop(),
                                    ),
                                    makeDialogButton(
                                      "  Ok  ",
                                      AppColors.persimmonNormal,
                                      () {
                                        HiveHelper.deleteLocation(index);
                                        Navigator.of(context).pop();
                                        loadLocations();
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                            child: CircleAvatar(
                              backgroundColor: AppColors.persimmonNormal,
                              child: Icon(
                                Icons.delete_outline_outlined,
                                color: AppColors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    separatorBuilder: (context, index) => Divider(),
                  ),

                  Spacer(),
                  makeCustomButton(
                    btnIcon: Icon(Icons.add, color: AppColors.white,),
                    btnLabel: "Add New Address",
                    btnColor: AppColors.dailyplusGreen,
                    labelColor: AppColors.white,
                    btnOnTap: () {
                      print("====================================");
                      print("OPEN THE MAP");
                      print("====================================");
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
