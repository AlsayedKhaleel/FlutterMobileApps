import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/app_bar.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/core/widgets/custom_button.dart';
import 'package:egrocery_plus/core/widgets/date_dialog.dart';
import 'package:egrocery_plus/features/cart/const/cart_constants.dart';
import 'package:egrocery_plus/features/cart/cubit/cart_cubit.dart';
import 'package:egrocery_plus/features/payment/view/payment_methods_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class MyBagScreen extends StatefulWidget {
  const MyBagScreen({super.key});

  @override
  State<MyBagScreen> createState() => _MyBagScreenState();
}

class _MyBagScreenState extends State<MyBagScreen> {
  TextEditingController dateController = TextEditingController();
  String? paymentMethod;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: makeAppBar(label: "My Cart"),
      body: makeBluralBackground(
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            var cubit = context.read<CartCubit>();

            if (state is CartLoadingState) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is CartEmptyState) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Column(
                    spacing: 70,
                    mainAxisAlignment: .center,
                    children: [
                      SvgPicture.asset(
                        "${ConstValues.assetsRepo}/add_to_bag.svg",
                      ),
                      Text(
                        "There is no items in your cart right now. You can place some from home.",
                        textAlign: .center,
                        style: TextStyle(
                          color: AppColors.blackNormal,
                          fontWeight: .w500,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }

            if (state is CartSuccessState) {
              //simple casting to get the that list of the state.
              var cartItems = cubit.cartItems;
              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    spacing: 20,
                    crossAxisAlignment: .start,
                    children: [
                      SizedBox(height: 10),
                      Text(
                        "Products",
                        style: TextStyle(
                          color: AppColors.blackNormal,
                          fontSize: 16,
                          fontWeight: .w500,
                        ),
                      ),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        separatorBuilder: (context, index) =>
                            Divider(height: 35),
                        itemCount: cartItems?.length ?? 0,
                        itemBuilder: (context, index) => Row(
                          spacing: 15,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: .circular(9),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: ClipRRect(
                                  borderRadius: .circular(9),
                                  child: ClipRRect(
                                    borderRadius: .circular(20),
                                    child: Image.network(
                                      cartItems?[index].product?.image ?? "",
                                      height: 120,
                                      width: 100,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Column(
                              crossAxisAlignment: .start,
                              children: [
                                SizedBox(
                                  width: 200,
                                  height: 55,
                                  child: Text(
                                    cartItems?[index].product?.description ??
                                        "",
                                    style: TextStyle(
                                      color: AppColors.blackNormal,
                                      fontSize: 16,
                                      fontWeight: .bold,
                                    ),
                                  ),
                                ),
                                Row(
                                  spacing: 20,
                                  children: [
                                    Text(
                                      "\$${cartItems?[index].product?.price}",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: .bold,
                                        color: AppColors.tangoNormal,
                                      ),
                                    ),
                                    // Spacer(),
                                    Row(
                                      children: [
                                        makeTallyButton(
                                          icon: Icons.remove,
                                          color: AppColors.persimmonNormal,
                                          tallyOnPressed: () {
                                            cubit.tallyMinus(
                                              index,
                                              cartItems![index].id ?? 1,
                                            );
                                          },
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 15.0,
                                          ),
                                          child: Text(
                                            "${cubit.productsQuantities![index]}",
                                            style: TextStyle(
                                              color: AppColors.blackNormal,
                                              fontWeight: .w400,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        makeTallyButton(
                                          icon: Icons.add,
                                          color: AppColors.dailyplusGreen,
                                          tallyOnPressed: () {
                                            cubit.tallyPlus(
                                              index, // index in the cubit's offset list.
                                              cartItems![index].id ??
                                                  1, // item's id on the server.
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      makeCustomButton(
                        btnLabel: "Add More Products",
                        btnColor: AppColors.oceanGreen,
                        labelColor: AppColors.dailyplusGreen,
                        btnOnTap: () {},
                      ),

                      Text(
                        "Expected Date & Time",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .bold,
                          color: AppColors.blackNormal,
                        ),
                      ),
                      TextFormField(
                        controller: dateController,
                        readOnly: true,
                        onTap: () async {
                          DateTime? selectedDate = await makeDateDialog(
                            context,
                          );
                          if (selectedDate != null) {
                            dateController.text = selectedDate
                                .toString()
                                .split(" ")
                                .first;
                          }
                        },
                        decoration: InputDecoration(
                          hint: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12.0),
                            child: Text(
                              "Select Date",
                              style: TextStyle(
                                color: AppColors.blackNormal,
                                fontSize: 20,
                                fontWeight: .w400,
                              ),
                            ),
                          ),
                          prefixIcon: Icon(Icons.calendar_month_outlined),
                          suffixIcon: Icon(Icons.keyboard_arrow_down_outlined),
                          border: .none,
                          filled: true,
                          fillColor: AppColors.greyNormal,
                        ),
                      ),

                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          mainAxisSpacing: 16,
                          crossAxisSpacing: 16,
                          childAspectRatio: 1.5,
                        ),
                        itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            cubit.selectExpectedTime(index);
                          },
                          child: Container(
                            height: 52,
                            alignment: .center,
                            decoration: BoxDecoration(
                              color: AppColors.greyNormal,
                              border: Border.all(
                                width: 2,
                                color: index == cubit.selectedTimeIndx
                                    ? AppColors.dailyplusGreen
                                    : AppColors.greyNormal,
                              ),
                              borderRadius: .circular(9),
                            ),
                            child: Text(
                              expectedTimes[index],
                              style: TextStyle(
                                color: AppColors.blackNormal,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        itemCount: expectedTimes.length,
                      ),

                      Column(
                        spacing: 20,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Delivery Location",
                                style: TextStyle(
                                  color: AppColors.blackNormal,
                                  fontSize: 16,
                                  fontWeight: .bold,
                                ),
                              ),
                              Spacer(),

                              InkWell(
                                onTap: () {},
                                child: Text(
                                  "Change",
                                  style: TextStyle(
                                    color: AppColors.dailyplusGreen,
                                    fontSize: 16,
                                    fontWeight: .bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          Row(
                            spacing: 20,
                            children: [
                              CircleAvatar(
                                backgroundColor: AppColors.greyMedium,
                                child: Icon(
                                  Icons.location_on_outlined,
                                  color: AppColors.blackNormal,
                                ),
                              ),
                              SizedBox(
                                width: 260,
                                child: Text(
                                  "Floor 4, Wakil Tower, Ta 131 Gulshan Badda Link Road",
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: AppColors.blackNormal,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      Column(
                        spacing: 15,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Subtotal",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: AppColors.blackNormal,
                                ),
                              ),
                              Spacer(),
                              Text("\$362"),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "Delivery Charge",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: AppColors.blackNormal,
                                ),
                              ),
                              Spacer(),
                              Text(
                                "\$50",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: AppColors.blackNormal,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "Total",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: AppColors.blackNormal,
                                  fontWeight: .bold,
                                ),
                              ),
                              Spacer(),
                              Text(
                                "\$412",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: .bold,
                                  color: AppColors.blackNormal,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        "Payment Method",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .bold,
                          color: AppColors.blackNormal,
                        ),
                      ),
                      makeCustomButton(
                        btnLabel: "",
                        btnColor: AppColors.oceanGreen,
                        labelColor: AppColors.white,
                        btnHeight: 85,
                        btnIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.oceanGreen,
                              borderRadius: .circular(12),
                            ),
                            width: double.infinity,
                            height: double.infinity,
                            child: Row(
                              spacing: 20,
                              mainAxisAlignment: .center,
                              children: [
                                CircleAvatar(
                                  radius: 25,
                                  backgroundColor: AppColors.dailyplusGreen,
                                  child: Icon(
                                    Icons.currency_bitcoin,
                                    size: 30,
                                    color: AppColors.white,
                                  ),
                                ),
                                SizedBox(
                                  width: 180,
                                  child: Text(
                                    cubit.paymentMethod == null
                                        ? "Tap Here To Select Your Payment Method"
                                        : "You selected\n${cubit.paymentMethod}",
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: AppColors.blackNormal,
                                    ),
                                  ),
                                ),
                                Spacer(),
                                Icon(Icons.arrow_forward_ios_rounded),
                              ],
                            ),
                          ),
                        ),
                        btnOnTap: () async {
                          var resutl = await Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => PaymentMethodsScreen(),
                            ),
                          );
                          cubit.selectPaymentMethod(resutl);
                          print("========================");
                          print(resutl);
                          print("========================");
                        },
                      ),

                      makeCustomButton(
                        btnLabel: "Place Order",
                        btnColor: AppColors.dailyplusGreen,
                        labelColor: AppColors.white,
                        btnIcon: Icon(
                          Icons.arrow_forward,
                          color: AppColors.white,
                        ),
                        btnOnTap: () async {
                         await ApiHelper.placeOrder(
                            address: {
                              "street": "123 Main St",
                              "city": "New York",
                              "state": "NY",
                              "zipCode": "10001",
                              "country": "USA",
                            },
                            paymentMethod: cubit.paymentMethod ?? "",
                          );
                        },
                      ),
                      SizedBox(height: 15),
                    ],
                  ),
                ),
              );
            }

            return Container();
          },
        ),
      ),
      floatingActionButton: null,
    );
  }

  ///Make those buttons that control the item's count.
  Widget makeTallyButton({
    void Function()? tallyOnPressed,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      width: 35,
      height: 35,
      child: FittedBox(
        child: FloatingActionButton(
          onPressed: tallyOnPressed,
          backgroundColor: color,
          child: Icon(icon, color: AppColors.white),
        ),
      ),
    );
  }
}
