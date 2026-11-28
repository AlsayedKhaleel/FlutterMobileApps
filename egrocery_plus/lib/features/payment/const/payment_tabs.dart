import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:flutter/material.dart';

class PaymentTab {
  static final tabsCount = 2;
  static final List<Widget> tabsIcons = [
    Icon(Icons.payment),
    Icon(Icons.attach_money_sharp),
  ];
  static final tabsLabels = ["Credit / Debit card", "Cash on Delivery"];
  static final labelStyle = TextStyle(
    color: AppColors.blackNormal,
    fontSize: 20,
    fontWeight: .bold,
  );

  String? tabLabel;
  Widget? tabIcon;
  PaymentTab(int tabIndex) {
    tabLabel = tabsLabels[tabIndex];
    tabIcon = tabsIcons[tabIndex];
  }
}
