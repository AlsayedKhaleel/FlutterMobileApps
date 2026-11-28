import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/features/product_details/cubit/product_details_cubit.dart';
import 'package:egrocery_plus/features/products/model/products_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class ProductDetailsScreen extends StatelessWidget {
  ProductModel? product;
  String? categoryName;
  ProductDetailsScreen({
    super.key,
    required this.product,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: makeAppBar(
        label: "Product Detials",
        barLeading: Icon(Icons.arrow_back),
        leadingOnTap: () => Navigator.of(context).pop(),
      ),
      body: makeBluralBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15),
            child: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
              builder: (context, state) {
                if (state is ProductDetailsLoadingSimilersState) {
                  return Center(child: CircularProgressIndicator());
                }

                if (state is ProductDetailsLoadedSimilersState) {
                  List<ProductModel>? similerProducts = state.similerProducts;

                  return Column(
                    spacing: 15,
                    crossAxisAlignment: .start,
                    children: [
                      Center(
                        child: Container(
                          width: 294,
                          height: 300,
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: .circular(9),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(50.0),
                            child: ClipRRect(
                              borderRadius: .circular(9),
                              child: Image.network(
                                product?.image ?? "",
                                width: 150,
                                height: 150,
                              ),
                            ),
                          ),
                        ),
                      ),

                      Text(
                        product?.name ?? "",
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.blackNormal,
                          fontWeight: .w400,
                        ),
                      ),

                      Row(
                        children: [
                          Text(
                            product?.brand ?? "",
                            style: TextStyle(
                              overflow: .ellipsis,
                              fontSize: 29,
                              color: AppColors.blackNormal,
                              fontWeight: .bold,
                            ),
                          ),
                          Spacer(),
                          Text(
                            "\$${product?.price}",
                            style: TextStyle(
                              fontSize: 29,
                              color: AppColors.dailyplusGreen,
                              fontWeight: .bold,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          Icon(Icons.menu_open_rounded),
                          Text(
                            categoryName ?? "",
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.blackNormal,
                              fontWeight: .w400,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          Icon(Icons.menu),
                          Text(
                            product?.description ?? "",
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.blackNormal,
                              fontWeight: .w400,
                            ),
                          ),
                        ],
                      ),
                      if (similerProducts!.isEmpty) SizedBox(height: 200),
                      if (similerProducts.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 40, bottom: 20.0),
                          child: Text(
                            "You can also check these items.",
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.blackNormal,
                              fontWeight: .w400,
                            ),
                          ),
                        ),

                      ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5.0),
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: .circular(20),
                                    color: AppColors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(15.0),
                                    child: ClipRRect(
                                      borderRadius: .circular(20),
                                      child: Image.network(
                                        similerProducts[index].image ?? "",
                                        height: 100,
                                        width: 100,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 15),
                                Column(
                                  crossAxisAlignment: .start,
                                  children: [
                                    Container(
                                      width: 205,
                                      child: Text(
                                        similerProducts[index].description ??
                                            "",
                                        style: TextStyle(
                                          color: AppColors.blackNormal,
                                          fontSize: 16,
                                          fontWeight: .w400,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "\$${similerProducts[index].price}",
                                      style: TextStyle(
                                        color: AppColors.tangoNormal,
                                        fontSize: 20,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                        itemCount: similerProducts.length,
                        separatorBuilder: (context, index) => Divider(),
                      ),

                      makeCustomButton(
                        btnLabel: "Add To Bag",
                        btnFontSize: 22,
                        btnColor: AppColors.dailyplusGreen,
                        labelColor: AppColors.white,
                        btnIcon: Icon(
                          Icons.shopping_bag_outlined,
                          color: AppColors.white,
                        ),
                        btnOnTap: () async {
                          await ApiHelper.addToCart(
                            productId: product?.id ?? 1,
                            quantity: 1,
                          );

                          Get.snackbar(
                            "Hint",
                            "Product Added To Cart!",
                            backgroundColor: AppColors.dailyplusGreen,
                            colorText: AppColors.white,
                          );
                        },
                      ),
                    ],
                  );
                }
                return state is ProductDetailsErrorSimilersState
                    ? Center(child: Text(state.errorMessage))
                    : Text("");
              },
            ),
          ),
        ),
      ),
    );
  }
}
