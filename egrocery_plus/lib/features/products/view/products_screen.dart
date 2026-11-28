import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/features/product_details/cubit/product_details_cubit.dart';
import 'package:egrocery_plus/features/product_details/view/product_details_screen.dart';
import 'package:egrocery_plus/features/products/cubit/products_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

class ProductsScreen extends StatelessWidget {
  int categoryId;
  String categoryName;
  ProductsScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: makeAppBar(
        label: categoryName,
        barLeading: Icon(Icons.arrow_back),
        leadingOnTap: () {
          Navigator.of(context).pop();
        },
      ),

      body: makeBluralBackground(
        child: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            if (state is ProductsLoadingState) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is ProductsLoadedState) {
              final model = state.model.data
                  ?.where((e) => e.categoryId == categoryId)
                  .toList();

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  mainAxisAlignment: .start,
                  children: [
                    SizedBox(height: 20),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        mainAxisExtent: 290, // controls the child's height.
                        crossAxisCount: 2,
                        mainAxisSpacing: 20,
                        crossAxisSpacing: 30,
                      ),
                      itemBuilder: (context, index) => Container(
                        decoration: BoxDecoration(
                          borderRadius: .circular(9),
                          color: AppColors.white,
                        ),
                        child: Column(
                          crossAxisAlignment: .start,
                          mainAxisAlignment: .spaceBetween,
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(9),
                                    color: AppColors.greyNormal,
                                  ),
                                ),

                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (context) => BlocProvider(
                                          create: (context) =>
                                              ProductDetailsCubit()
                                                ..fetchSimilerProducts(
                                                  categoryId:
                                                      model![index]
                                                          .categoryId ??
                                                      1,
                                                  productId:
                                                      model[index].id ?? 1,
                                                ),
                                          child: ProductDetailsScreen(
                                            product: model?[index],
                                            categoryName: categoryName,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24.0,
                                      vertical: 10,
                                    ),
                                    child: Center(
                                      child: ClipRRect(
                                        borderRadius: .circular(20),
                                        child: Image.network(
                                          model?[index].image ?? "",
                                          height: 100,
                                          width: 100,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            Text(
                              model?[index].name ?? "",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: .bold,
                                color: AppColors.blackNormal,
                              ),
                            ),
                            SizedBox(height: 33),
                            Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  "\$${model?[index].price}",
                                  style: TextStyle(
                                    color: AppColors.tangoNormal,
                                    fontSize: 16,
                                    fontWeight: .w500,
                                  ),
                                ),
                                SizedBox(height: 12),
                                makeCustomButton(
                                  btnLabel: "Add To Bag",
                                  isPreIcon: true,
                                  btnFontSize: 17,
                                  btnIcon: Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: Icon(
                                      Icons.shopping_bag_outlined,
                                      color: AppColors.white,
                                    ),
                                  ),
                                  btnColor: AppColors.dailyplusGreen,
                                  labelColor: AppColors.white,
                                  btnOnTap: () async {
                                    //place the product in the cart.
                                    await ApiHelper.addToCart(
                                      productId: model?[index].id ?? 1,
                                      quantity: 1,
                                    );

                                    //User feedback.
                                    Get.snackbar(
                                      "Hint",
                                      "Product Added To Cart!",
                                      backgroundColor: AppColors.dailyplusGreen,
                                      colorText: AppColors.white,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      itemCount: model?.length,
                    ),
                  ],
                ),
              );
            } else {
              return state is ProductsErrorState
                  ? Center(child: Text(state.errorMessage))
                  : Text("");
            }
          },
        ),
      ),
    );
  }
}
