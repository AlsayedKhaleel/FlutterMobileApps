import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

///Make actions alert dialog.
AlertDialog makeAlertDialog({
  required String dialogTitle,
  required void Function() redOnTap,
  required void Function() greenOnTap,
}) {
  return AlertDialog(
    alignment: .center,
    backgroundColor: AppColors.greyMedium,
    title: SizedBox(
      width: 150,
      child: Text(
        dialogTitle,
        textAlign: .center,
        style: TextStyle(
          fontSize: 24,
          fontWeight: .bold,
          color: AppColors.blackNormal,
        ),
      ),
    ),
    actions: [
      Column(
        spacing: 15,
        children: [
          makeCustomButton(
            btnLabel: "Go Back",
            btnColor: AppColors.dailyplusGreen,
            labelColor: AppColors.white,
            btnIcon: Icon(Icons.arrow_back, color: AppColors.white),
            btnOnTap: greenOnTap,
          ),
          makeCustomButton(
            btnLabel: "Confirm",
            btnColor: AppColors.persimmonNormal,
            labelColor: AppColors.white,
            btnIcon: Icon(
              Icons.delete_outline_outlined,
              color: AppColors.white,
            ),
            btnOnTap: redOnTap,
          ),
        ],
      ),
    ],
  );
}
