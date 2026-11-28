part of 'cart_cubit.dart';

@immutable
sealed class CartState {}

final class CartInitial extends CartState {}

///Success operation, the grand parent of success ops.
final class CartSuccessState extends CartState {}

///Empty cart.
final class CartEmptyState extends CartState {}

///Cart Loading state.
final class CartLoadingState extends CartState {}

///Cart Loading state.
final class CartErrorState extends CartState {
  String errorMessage;
  CartErrorState({required this.errorMessage});
}

///Cart LoadED state.
final class CartLoadedSuccessState extends CartSuccessState {}

///Changing the expected time of package delivery.
final class CartExpectedTimeChangeState extends CartSuccessState {}

///Package Quantity changed.
final class CartQuantityChangeState extends CartSuccessState {}

///The user selected a pyment method.
final class CartChangePaymentMethodState extends CartSuccessState {}
