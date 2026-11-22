import 'package:edupro/core/helpers/app_colors.dart';
import 'package:flutter/material.dart';

/// Confirmation buttons of alert's dialgo.
Widget makeDialogButton({
  required String label,
  required Color color,
  void Function()? onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Text(
          label,
          style: TextStyle(color: AppColors.primaryColor, fontSize: 20),
        ),
      ),
    ),
  );
}
