import 'dart:io';
import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/extensions/name_validation.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/core/widgets/custom_textfield.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class AddToWishlist extends StatefulWidget {
  const AddToWishlist({super.key});

  @override
  State<AddToWishlist> createState() => _AddToWishlistState();
}

class _AddToWishlistState extends State<AddToWishlist> {
  TextEditingController nameController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  TextEditingController brandController = TextEditingController();
  List<File> productImages = [];

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: makeAppBar(
        label: "Add To Wishlist",
        barLeading: Icon(Icons.arrow_back),
        leadingOnTap: () {
          Navigator.of(context).pop();
        },
      ),
      body: makeBluralBackground(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16.0, top: 35),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                spacing: 15,
                children: [
                  CustomTextfield(
                    fieldPreIcon: Icon(Icons.shopping_basket_outlined),
                    fieldHintText: "Product Name",
                    isPasswordField: false,
                    fieldController: nameController,
                    fieldValidator: (name) => name!.isValidName(),
                  ),
                  CustomTextfield(
                    fieldPreIcon: Icon(Icons.settings_ethernet_outlined),
                    fieldHintText: "Amount",
                    isPasswordField: false,
                    fieldController: amountController,
                    fieldValidator: (amount) =>
                        amount!.isEmpty ? "Need Product Amount" : null,
                  ),
                  CustomTextfield(
                    fieldPreIcon: Icon(Icons.crop_din_rounded),
                    fieldHintText: "Brand (Optional)",
                    isPasswordField: false,
                    fieldController: brandController,
                    fieldValidator: null,
                  ),
                  SizedBox(height: 15),
                  if (productImages.isNotEmpty)
                    ListView.separated(
                      separatorBuilder: (c, i) => SizedBox(height: 10),
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) => Stack(
                        alignment: .topRight,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              border: .all(
                                color: AppColors.greyExtra,
                                width: 1,
                              ),
                              color: AppColors.white,
                              borderRadius: .circular(9),
                            ),
                            width: double.infinity,
                            height: 350,
                            child: Image.file(productImages[index]),
                          ),
                          GestureDetector(
                            onTap: () {
                              productImages.removeAt(index);
                              setState(() {});
                            },
                            child: Icon(
                              Icons.delete,
                              color: AppColors.persimmonNormal,
                              size: 35,
                            ),
                          ),
                        ],
                      ),
                      itemCount: productImages.length,
                    ),
                  GestureDetector(
                    onTap: () async {
                      File? file = await loadProductImage();
                      if (file != null) {
                        productImages.add(file);
                        setState(() {});
                      }
                    },
                    child: SizedBox(
                      width: double.infinity,
                      child: SvgPicture.asset(
                        "${ConstValues.assetsRepo}/upload_image.svg",
                      ),
                    ),
                  ),

                  if (productImages.isEmpty) SizedBox(height: 270),
                  makeCustomButton(
                    btnLabel: "Save To Wishlist",
                    btnColor: AppColors.dailyplusGreen,
                    labelColor: AppColors.white,
                    btnIcon: Icon(Icons.save_outlined, color: AppColors.white),
                    btnOnTap: () {
                      if (_formKey.currentState!.validate()) {
                        Get.snackbar(
                          "Hint",
                          "Product Added To Wishlist!",
                          backgroundColor: AppColors.dailyplusGreen,
                          colorText: AppColors.white,
                        );

                        Navigator.of(context).pop();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  ///PIcks the image from the phone.
  Future<File?> loadProductImage() async {
    PlatformFile? file = await FilePicker.pickFile();
    if (file == null) return null;
    return File(file.uri.toFilePath());
  }

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    amountController.dispose();
    brandController.dispose();
  }
}
