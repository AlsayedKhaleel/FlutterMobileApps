import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/features/wishlist/cubit/wishlist_cubit.dart';
import 'package:egrocery_plus/features/wishlist/view/add_to_wishlist.dart';
import 'package:egrocery_plus/features/wishlist/view/wish_item_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: makeAppBar(
        label: "WishlistScreen",
        leadingOnTap: () => Navigator.of(context).pop(),
        barLeading: Icon(Icons.arrow_back),
      ),
      body: makeBluralBackground(
        child: BlocBuilder<WishlistCubit, WishlistState>(
          builder: (context, state) {
            if (state is WishlistErrorState) {
              return Expanded(child: Center(child: Text(state.errorMessage)));
            }
            if (state is WishlistEmptyState) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 15,
                ),
                child: Stack(
                  alignment: .bottomCenter,
                  children: [
                    Column(
                      crossAxisAlignment: .center,
                      children: [
                        SvgPicture.asset(
                          "${ConstValues.assetsRepo}/no-ongoing-orders.svg",
                        ),
                        SizedBox(
                          width: 300,
                          child: Text(
                            "There is no wishlist items right now. You can add some!",
                            textAlign: .center,
                            style: TextStyle(
                              color: AppColors.blackNormal,
                              fontWeight: .bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                    makeCustomButton(
                      btnLabel: "Add To WishlistScreen",
                      btnColor: AppColors.dailyplusGreen,
                      labelColor: AppColors.white,
                      btnIcon: Icon(Icons.add, color: AppColors.white),
                      btnOnTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => AddToWishlist(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            }

            if (state is WishlistLoadedSucessfulyState) {
              final items = state.items;
              return Column(
                children: [
                  ListView.separated(
                    shrinkWrap: true,
                    itemBuilder: (context, index) => InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                WishItemDetails(item: items[index]),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(
                          left: 10.0,
                          top: 15,
                          bottom: 15,
                        ),
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: .circular(9),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: Image.network(
                                    items[index].product?.image ?? "",
                                    fit: BoxFit.fill,
                                    width: 100,
                                    height: 100,
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(width: 15),
                            Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  "${items[index].product?.name}",
                                  style: TextStyle(
                                    color: AppColors.blackNormal,
                                    fontSize: 20,
                                    fontWeight: .bold,
                                  ),
                                ),
                                Text(
                                  "${items[index].product?.description}",
                                  style: TextStyle(
                                    color: AppColors.blackNormal,
                                    fontSize: 20,
                                    fontWeight: .bold,
                                  ),
                                ),
                                Text(
                                  "\$${items[index].product?.price}",
                                  style: TextStyle(
                                    color: AppColors.tangoNormal,
                                    fontSize: 22,
                                    fontWeight: .bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    separatorBuilder: (context, index) => Divider(),
                    itemCount: items!.length,
                  ),

                  if (state is! WishlistLoadingState) Spacer(),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15.0,
                      vertical: 15,
                    ),
                    child: makeCustomButton(
                      btnLabel: "Add To WishlistScreen",
                      btnColor: AppColors.dailyplusGreen,
                      labelColor: AppColors.white,
                      btnIcon: Icon(Icons.add, color: AppColors.white),
                      btnOnTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => AddToWishlist(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            }

            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
