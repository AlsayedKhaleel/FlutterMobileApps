import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/helpers/hive_helper.dart';
import 'package:egrocery_plus/core/widgets/alert_dialog.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/features/my_address/cubit/address_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class MyAddressses extends StatelessWidget {
  const MyAddressses({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: makeAppBar(
        label: "My Addresses",
        barLeading: Icon(Icons.arrow_back),
        leadingOnTap: () => Navigator.of(context).pop(),
      ),

      body: makeBluralBackground(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 15.0, left: 10, right: 10),
          child: Column(
            children: [
              BlocBuilder<AddressCubit, AddressState>(
                builder: (context, state) {
                  final cubit = context.read<AddressCubit>();

                  // IF we have addresses stored, and were loaded successfuly.
                  if (state is AddressLoadedSuccessState) {
                    final addressesList = state.addresses;
                    return ListView.separated(
                      shrinkWrap: true,
                      itemCount: addressesList.length,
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
                                  addressesList[index].label ?? "",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: .bold,
                                    color: AppColors.blackNormal,
                                  ),
                                ),
                                Text(
                                  addressesList[index].address ?? "",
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
                                    dialogTitle:
                                        "Are you sure about this action?",
                                    redOnTap: () {
                                      HiveHelper.deleteAddress(index);
                                      Navigator.of(context).pop();
                                      cubit.loadLocations();
                                    },
                                    greenOnTap: () =>
                                        Navigator.of(context).pop(),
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
                    );
                  }

                  //IF there are no any addresses there.
                  if (state is AddressEmptyState) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 100),
                      child: Column(
                        spacing: 70,
                        children: [
                          SvgPicture.asset(
                            "${ConstValues.assetsRepo}/empty_locations.svg",
                          ),
                          Text(
                            "Opps! We can’t find your address! But you can add it from location screen.",
                            textAlign: .center,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: .bold,
                              color: AppColors.blackNormal,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  //IF there is an error/ or loading.
                  return Center(child: CircularProgressIndicator());
                },
              ),

              Spacer(),
              makeCustomButton(
                btnIcon: Icon(Icons.add, color: AppColors.white),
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
      ),
    );
  }
}
