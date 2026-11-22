import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:flutter/material.dart';

AlertDialog makeAlertDialog({
  List<Widget>? dialogActions,
  String? dialogContent,
  IconData? icon,
  String? dialogTitle,
}) {
  return AlertDialog(
    alignment: .center,
    backgroundColor: AppColors.greyMedium,
    icon: Icon(icon, size: 30),
    title: Text(dialogTitle ?? ""),
    titleTextStyle: TextStyle(
      color: AppColors.blackNormal,
      fontSize: 18,
      fontWeight: .bold,
    ),
    content: Row(
      mainAxisAlignment: .center,
      children: [Text(dialogContent ?? "")],
    ),
    contentTextStyle: TextStyle(
      color: AppColors.blackNormal,
      fontSize: 18,
      fontWeight: .w400,
      overflow: TextOverflow.ellipsis,
    ),
    actionsAlignment: MainAxisAlignment.spaceAround,
    actions: dialogActions,
  );
}
