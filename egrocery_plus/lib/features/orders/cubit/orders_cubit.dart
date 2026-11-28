import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/features/orders/model/order_model.dart';
import 'package:meta/meta.dart';

part 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit() : super(OrdersInitial());

  ///Fetching the orders from the API.
  void fetchOrders() async {
    try {
      emit(OrdersLoadingState());
      Response ordersResponse = await ApiHelper.fetchOrdersByUser();
      OrderModel orderModel = OrderModel.fromJson(ordersResponse.data);

      if (!isClosed) {
        if (orderModel.data == null || orderModel.data!.isEmpty) {
          emit(OrdersEmptyState());
        } else {
          emit(OrdersLoadedState(orders: orderModel.data));
        }
      }
    } catch (e) {
      if (!isClosed) {
        emit(OrdersErrorState(errorMessage: e.toString()));
      }
    }
  }
}
