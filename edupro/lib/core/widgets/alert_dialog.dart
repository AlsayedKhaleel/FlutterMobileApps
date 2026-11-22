import 'package:edupro/core/helpers/app_colors.dart';
import 'package:flutter/material.dart';

// App's alert dialogs.
AlertDialog makeAlertDialog({
  Widget? dialogContent,
  IconData? icon,
  String? dialogTitle,
  List<Widget>? buttons,
}) {
  return AlertDialog(
    alignment: .center,
    icon: Icon(icon, size: 30),
    title: Text(dialogTitle ?? ""),
    titleTextStyle: TextStyle(
      color: AppColors.blackNormal,
      fontSize: 18,
      fontWeight: .bold,
    ),
    content: dialogContent,
    contentTextStyle: TextStyle(
      color: AppColors.blackNormal,
      fontSize: 18,
      fontWeight: .w400,
      overflow: TextOverflow.ellipsis,
    ),
    actionsAlignment: MainAxisAlignment.spaceAround,
    actions: buttons,
  );
}
