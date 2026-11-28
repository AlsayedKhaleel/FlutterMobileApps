import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/features/cart/model/cart_products_model.dart';
import 'package:meta/meta.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  List<int>?
  productsQuantities; // This contains the offset numbers that change the quantity of each corresponding product.
  List<Item>? cartItems; // The items of the cart.
  int selectedTimeIndx = -1;
  String? paymentMethod;

  CartCubit() : super(CartInitial());

  ///Fetching the cart's content.
  void fetchUserCart() async {
    emit(CartLoadingState());
    try {
      //Fetch the data from the API.
      Response response = await ApiHelper.fetchUserCart();

      //Convert it from list of maps into an object then a list of them for consistancy.
      var cartProductsModel = CartProductsModel.fromJson(response.data);
      cartItems = cartProductsModel.data?.items;

      //Those are the changing number of products quantities.
      productsQuantities = List.generate(
        cartItems?.length ?? 0,
        (index) => cartItems![index].quantity ?? 0,
      );

      //If the screen still there (displayed).
      if (!isClosed) {
        if (cartItems!.isEmpty) {
          emit(CartEmptyState());
        } else {
          emit(CartLoadedSuccessState());
        }
      }
    } catch (e) {
      if (!isClosed) {
        emit(CartErrorState(errorMessage: e.toString()));
      }
    }
  }

  ///Changes the delivery expected time.
  void selectExpectedTime(int timeIndx) {
    emit(CartExpectedTimeChangeState());
    selectedTimeIndx = timeIndx;
  }

  ///Changes the quantity of a product (increase).
  void tallyPlus(int productIndx, int itemId) async {
    print("===============================");
    print(productIndx);
    print(itemId);
    print("===============================");
    emit(CartQuantityChangeState());

    if (productsQuantities?[productIndx] != null) {
      productsQuantities?[productIndx]++;

      // Change it on the server.
      Response response = await ApiHelper.changeProductQuantity(
        itemId: itemId,
        quantity: productsQuantities![productIndx],
      );

      print("===============================");
      print(response.data);
      print("===============================");
    }
  }

  ///Changes the quantity of a product (decrease).
  void tallyMinus(int productIndx, int itemId) async {
    emit(CartQuantityChangeState());
    if (productsQuantities?[productIndx] != null) {
      if (productsQuantities![productIndx] > 1) {
        productsQuantities![productIndx]--;

        // Change it on the server.
        await ApiHelper.changeProductQuantity(
          itemId: itemId,
          quantity: productsQuantities![productIndx],
        );
      }
    }
  }

  ///Change the payment method display.
  void selectPaymentMethod(String? method) {
    emit(CartChangePaymentMethodState());
    paymentMethod = method;
  }
}
