part of 'product_details_cubit.dart';

@immutable
sealed class ProductDetailsState {}

final class ProductDetailsInitial extends ProductDetailsState {}


///Fetching similer product's details.
final class ProductDetailsLoadingSimilersState
    extends ProductDetailsState {}


///Similer products fetched successfully.
final class ProductDetailsLoadedSimilersState extends ProductDetailsState {
  List<ProductModel>? similerProducts;
  ProductDetailsLoadedSimilersState({required this.similerProducts});
}

///IF we got an error while fetching them.
final class ProductDetailsErrorSimilersState extends ProductDetailsState {
  String errorMessage;
  ProductDetailsErrorSimilersState({required this.errorMessage});
}
