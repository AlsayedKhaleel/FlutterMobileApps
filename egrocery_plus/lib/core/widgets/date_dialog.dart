import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:flutter/material.dart';

///Opens date dialog to select from.
  Future<DateTime?> makeDateDialog(BuildContext context) async {
    return showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            datePickerTheme: DatePickerThemeData(
              // Header
              headerBackgroundColor: AppColors.tangoNormal,
              headerForegroundColor: AppColors.white,

              // Selected day
              dayBackgroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? AppColors.white
                    : null,
              ),
              dayForegroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? AppColors.blackNormal
                    : null,
              ),

              //today's colors.
              todayBackgroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? AppColors.tangoNormal
                    : null,
              ),

              // Cancel and OK buttons
              cancelButtonStyle: TextButton.styleFrom(
                foregroundColor: AppColors.persimmonNormal,
              ),
              confirmButtonStyle: TextButton.styleFrom(
                foregroundColor: AppColors.dailyplusGreen,
              ),
            ),
          ),
          child: child!,
        );
      },
    );
  }