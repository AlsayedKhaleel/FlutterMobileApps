import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/features/payment/const/payment_tabs.dart';
import 'package:flutter/material.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  List<PaymentTab> paymentTabs = List.generate(
    PaymentTab.tabsCount,
    (index) => PaymentTab(index),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: makeAppBar(
        label: "Payment Method",
        barLeading: Icon(Icons.arrow_back, color: AppColors.white),
      ),
      body: makeBluralBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30),
          child: Column(
            children: [
              ListView.separated(
                itemCount: 2,
                shrinkWrap: true,
                separatorBuilder: (c, i) => Divider(height: 67),
                itemBuilder: (context, index) => InkWell(
                  onTap: () {
                    Navigator.pop(context, paymentTabs[index].tabLabel);
                  },
                  child: Row(
                    spacing: 20,
                    children: [
                      ?paymentTabs[index].tabIcon,
                      Text(
                        paymentTabs[index].tabLabel ?? "",
                        style: PaymentTab.labelStyle,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: null,
    );
  }
}
