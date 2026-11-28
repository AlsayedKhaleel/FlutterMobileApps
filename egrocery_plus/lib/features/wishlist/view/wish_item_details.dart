import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/features/orders/model/order_model.dart';
import 'package:flutter/material.dart';

class WishItemDetails extends StatefulWidget {
  Item item;
  WishItemDetails({super.key, required this.item});

  @override
  State<WishItemDetails> createState() => _WishItemDetailsState();
}

class _WishItemDetailsState extends State<WishItemDetails> {
  @override
  Widget build(BuildContext context) {
    print("=============================");
    print(widget.item.product?.image);
    print("=============================");
    return Scaffold(
      appBar: makeAppBar(
        label: "",
        barLeading: Icon(Icons.arrow_back),
        leadingOnTap: () => Navigator.of(context).pop(),
      ),
      body: makeBluralBackground(
        child: Padding(
          padding: const EdgeInsets.all(17.0),
          child: Column(
            spacing: 15,
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 35),
              Center(
                child: Container(
                  height: 300,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(40),
                    child: ClipRRect(
                      borderRadius: .circular(9),
                      child: Image.network(widget.item.product?.image ?? ""),
                    ),
                  ),
                ),
              ),
              Text(
                "${widget.item.product?.description}",
                style: TextStyle(
                  color: AppColors.blackNormal,
                  fontSize: 20,
                  fontWeight: .w600,
                ),
              ),
              Row(
                spacing: 15,
                children: [
                  Icon(
                    Icons.format_list_bulleted,
                    color: AppColors.blackNormal,
                  ),
                  Text(
                    "${widget.item.product?.brand}",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: .w500,
                      color: AppColors.blackNormal,
                    ),
                  ),
                ],
              ),
              Spacer(),
              makeCustomButton(
                btnLabel: "Edit Info",
                btnColor: AppColors.dailyplusGreen,
                labelColor: AppColors.white,
                btnIcon: Icon(Icons.edit, color: AppColors.white),
                btnOnTap: () {},
              ),

              makeCustomButton(
                btnLabel: "Delete This",
                btnColor: AppColors.persimmonNormal,
                labelColor: AppColors.white,
                btnIcon: Icon(Icons.delete_outline, color: AppColors.white),
                btnOnTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
