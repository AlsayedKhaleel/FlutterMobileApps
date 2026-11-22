import 'package:dio/dio.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/core/helpers/app_colors.dart';
import 'package:egrocery_plus/core/helpers/constants.dart';
import 'package:egrocery_plus/features/orders/model/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _MyCustomTabState();
}

class _MyCustomTabState extends State<OrdersScreen> {
  _MyCustomTabState();
  Response? orders;
  OrderModel? orderModel;
  bool isLoading = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchOrders();
  }

  void fetchOrders() async {
    orders = await ApiHelper.fetchOrdersByUser();
    orderModel = OrderModel.fromJson(orders?.data);
    if (mounted) {
      isLoading = false;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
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
        body: isLoading
            ? Center(child: CircularProgressIndicator())
            : TabBarView(
                children: <Widget>[
                  getOngoingOrders(orderModel!.data, "processing"),
                  getOngoingOrders(orderModel!.data, "history"),
                  // getOrderHistory(orderModel!),
                ],
              ),
      ),
    );
  }

  ///Get ONLY orders in the way.
  Widget getOngoingOrders(List<Data?>? order, String status) {
    if (order == null) return Container();

    List<Data> userOrders = [];

    if (status == "processing") {
      userOrders = List<Data>.from(
        order.where((e) => e!.status == "processing").toList(),
      );
    } else {
      userOrders = List<Data>.from(order);
    }

    if (userOrders.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(35),
        child: Column(
          children: [
            SvgPicture.asset("$ASSET_REPO/no-ongoing-orders.svg"),
            Text(
              "There is no $status order right now. You can order from home",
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
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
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
                        "${orderModel!.data![index]!.status}",
                        style: TextStyle(
                          color: getOrderStatusColor(
                            orderModel!.data![index]!.status ?? "",
                          ),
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
