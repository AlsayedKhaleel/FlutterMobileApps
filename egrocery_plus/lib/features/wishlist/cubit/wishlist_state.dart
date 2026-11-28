part of 'wishlist_cubit.dart';

@immutable
sealed class WishlistState {}

final class WishlistInitial extends WishlistState {}

///Loading the wishlist.
final class WishlistLoadingState extends WishlistState {}

///Wishlist items loaded sucessfuly.
final class WishlistLoadedSucessfulyState extends WishlistState {
  List<Item>? items;
  WishlistLoadedSucessfulyState({required this.items});
}

///Wishlist items loaded sucessfuly, but empty.
final class WishlistEmptyState extends WishlistState {}

///Wishlist an error took place.
final class WishlistErrorState extends WishlistState {
  String errorMessage;
  WishlistErrorState({required this.errorMessage});
}
