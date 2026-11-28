import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_textfield.dart';
import 'package:egrocery_plus/features/home/cubit/home_cubit.dart';
import 'package:egrocery_plus/features/products/cubit/products_cubit.dart';
import 'package:egrocery_plus/features/products/view/products_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  bool isHomeScreen;
  HomeScreen({super.key, required this.isHomeScreen});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.greyNormal,
      appBar: makeAppBar(
        label: isHomeScreen ? "Grocery Plus" : "Categories",
        barAction: isHomeScreen
            ? Icon(CupertinoIcons.bell, color: AppColors.blackNormal, size: 30)
            : null,
      ),
      body: makeBluralBackground(
        child: Column(
          children: [
            // The same screen appears 2 times, with just this part as a difference,
            // i used this trick to not repeat myself in this screen.
            if (isHomeScreen)
              Padding(
                padding: const EdgeInsets.only(
                  left: 16,
                  right: 16,
                  bottom: 35,
                  top: 10,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.dailyplusWhiteGreen,
                          radius: 30,
                          child: Icon(
                            Icons.location_on_outlined,
                            color: AppColors.white,
                            size: 35,
                          ),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              "Your Location",
                              style: TextStyle(
                                color: AppColors.blackNormal,
                                fontSize: 15,
                                fontWeight: .w400,
                              ),
                            ),
                            Text(
                              "32 Llanberis Close, Tonteg, CF38 1HR",
                              style: TextStyle(
                                color: AppColors.blackNormal,
                                fontSize: 15,
                                fontWeight: .bold,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: AppColors.blackNormal,
                        ),
                      ],
                    ),
                    SizedBox(height: 25),
                    CustomTextfield(
                      fieldPreIcon: Icon(Icons.search),
                      fieldHintText: "Search Anything",
                      isPasswordField: false,
                      fieldController: SearchController(),
                      fieldValidator: null,
                    ),
                  ],
                ),
              ),
            // for Categories screen top padding.
            if (!isHomeScreen) SizedBox(height: 35),

            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is CategoriesLoadingState) {
                  return Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (state is CategoriesFetchedState) {
                  final model = state.model;
                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: .center,
                        children: [
                          // Your existing commented layout remains valid here...
                          GridView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2, // # of elements/row.
                                  mainAxisSpacing: 20,
                                  childAspectRatio: 0.90,
                                ),
                            itemBuilder: (context, index) => InkWell(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (BuildContext context) =>
                                        BlocProvider(
                                          create: (context) =>
                                              ProductsCubit()..fetchProducts(),
                                          child: ProductsScreen(
                                            categoryId:
                                                model.categories?[index].id ??
                                                1,
                                            categoryName:
                                                model.categories?[index].name ??
                                                "",
                                          ),
                                        ),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: .center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: ClipRRect(
                                          borderRadius: .circular(10),
                                          child: Image.network(
                                            "${model.categories?[index].image}",
                                          ),
                                        ),
                                      ),

                                      Text(
                                        model.categories?[index].name ?? "",
                                        style: TextStyle(
                                          color: AppColors.blackNormal,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            itemCount: model.categories?.length,
                          ),
                        ],
                      ),
                    ),
                  );
                } else {
                  return Center(child: Text("No Data Requested Yet."));
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
