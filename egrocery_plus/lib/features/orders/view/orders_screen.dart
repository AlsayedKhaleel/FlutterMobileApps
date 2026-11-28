import 'package:egrocery_plus/core/const/const_values.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/widgets/blural_background.dart';
import 'package:egrocery_plus/features/orders/cubit/orders_cubit.dart';
import 'package:egrocery_plus/features/orders/model/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          flexibleSpace: Image(
            image: AssetImage(
              '${ConstValues.assetsRepo}/appbar_background.png',
            ),
            fit: BoxFit.cover,
          ),
          leading: GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Icon(Icons.arrow_back, color: AppColors.blackNormal),
          ),
          title: const Text(
            'Orders',
            style: TextStyle(
              color: AppColors.blackNormal,
              fontSize: 20,
              fontWeight: .bold,
            ),
          ),
          bottom: const TabBar(
            indicatorColor: AppColors.dailyplusGreen,
            labelColor: AppColors.tangoNormal,
            unselectedLabelColor: AppColors.marinerNormal,
            tabs: <Widget>[
              Tab(
                child: Text(
                  "Ongoing",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: .w400,
                    color: AppColors.blackNormal,
                  ),
                ),
              ),
              Tab(
                child: Text(
                  "History",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: .w400,
                    color: AppColors.blackNormal,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: makeBluralBackground(
          child: BlocBuilder<OrdersCubit, OrdersState>(
            builder: (context, state) {
              // Loading those orders.
              if (state is OrdersLoadingState) {
                return Center(child: CircularProgressIndicator());
              }

              // we got them, hopefully!
              if (state is OrdersLoadedState) {
                return TabBarView(
                  children: <Widget>[
                    displayOrders(state.orders, "processing"),
                    displayOrders(state.orders, "delivered"),
                    // getOrderHistory(orderModel!),
                  ],
                );
              }

              if (state is OrdersEmptyState) {
                return TabBarView(
                  children: <Widget>[
                    displayOrders(<Data>[], "processing"),
                    displayOrders(<Data>[], "delivered"),
                    // getOrderHistory(orderModel!),
                  ],
                );
              }

              // otherwise, it's an error.
              return state is OrdersErrorState
                  ? Center(child: Text(state.errorMessage))
                  : Text("");
            },
          ),
        ),
      ),
    );
  }

  ///Get ONLY orders in the way.
  Widget displayOrders(List<Data?>? order, String status) {
    if (order == null || order.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(35),
        child: Column(
          children: [
            SvgPicture.asset("${ConstValues.assetsRepo}/no-ongoing-orders.svg"),
            Text(
              "There is no $status orders right now. You can order from home",
              textAlign: .center,
              style: TextStyle(
                color: AppColors.blackNormal,
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
          ],
        ),
      );
    }

    List<Data> userOrders = List<Data>.from(
      order.where((e) => e!.status == status).toList(),
    );

    if (userOrders.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(35),
        child: Column(
          children: [
            SvgPicture.asset("${ConstValues.assetsRepo}/no-ongoing-orders.svg"),
            Text(
              "There is no $status orders right now. You can order from home",
              textAlign: .center,
              style: TextStyle(
                color: AppColors.blackNormal,
                fontSize: 20,
                fontWeight: .bold,
              ),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
        child: ListView.separated(
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Row(
                crossAxisAlignment: .center,
                spacing: 20,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppColors.tangoNormal,
                    child: Icon(
                      Icons.shopping_basket_outlined,
                      size: 35,
                      color: AppColors.white,
                    ),
                  ),

                  Column(
                    spacing: 3,
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "Order #${userOrders[index].id}",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: .bold,
                          color: AppColors.blackNormal,
                        ),
                      ),
                      Text(
                        // "${orderModel!.data![index].status}",
                        status,
                        style: TextStyle(
                          color: getOrderStatusColor(status),
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "${userOrders[index].createdAt?.split("T").first}",
                        style: TextStyle(
                          color: AppColors.blackNormal,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Text(
                    "\$${userOrders[index].total}",
                    style: TextStyle(
                      color: AppColors.tangoNormal,
                      fontWeight: .bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            );
          },
          separatorBuilder: (context, index) => Divider(),
          itemCount: userOrders.length,
        ),
      );
    }
  }

  /// Pick up the suitable color with the order status.
  Color getOrderStatusColor(String status) {
    if (status.contains("delivered")) {
      return AppColors.dailyplusGreen;
    } else if (status.contains("cancelled")) {
      return AppColors.persimmonNormal;
    } else {
      return AppColors.marinerNormal;
    }
  }
}
