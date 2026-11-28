import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/features/orders/model/order_model.dart';
import 'package:meta/meta.dart';

part 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit() : super(WishlistInitial());

  void fetchWishlist() async {
    emit(WishlistLoadingState()); // loading the list.
    try {
      // fetching it from the API and converting them.
      Response response = await ApiHelper.fetchOrdersByUser();
      OrderModel wishlist = OrderModel.fromJson(response.data);

      // emit the suitable state.
      if (!isClosed) {
        if (wishlist.data == null || wishlist.data!.isEmpty) {
          emit(WishlistEmptyState());
        } else {
          emit(WishlistLoadedSucessfulyState(items: wishlist.data?[0].items));
        }
      }
      // we got an error here.
    } catch (e) {
      if (!isClosed) {
        emit(WishlistErrorState(errorMessage: e.toString()));
      }
    }
  }
}
