part of 'orders_cubit.dart';

@immutable
sealed class OrdersState {}

final class OrdersInitial extends OrdersState {}

///Fetching the orders from the API.
final class OrdersLoadingState extends OrdersState {}

///We've got them successfully.
final class OrdersLoadedState extends OrdersState {
  List<Data>? orders;
  OrdersLoadedState({required this.orders});
}

///We've got an error while fetching them.
final class OrdersErrorState extends OrdersState {
  String errorMessage;
  OrdersErrorState({required this.errorMessage});
}

///There are no orders.
final class OrdersEmptyState extends OrdersState {}
