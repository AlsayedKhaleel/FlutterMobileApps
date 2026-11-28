import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/features/products/model/products_model.dart';
import 'package:meta/meta.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit() : super(ProductDetailsInitial());

  ///Fetch the lower list of products that are under
  /// the same category of the product being displayed.
  void fetchSimilerProducts({
    required int categoryId,
    required int productId,
  }) async {
    emit(ProductDetailsLoadingSimilersState());
    try {
      //fetch data from the API.
      Response categoryResponse = await ApiHelper.getCategoryByID(categoryId);

      //extract the list of similer products.
      List<ProductModel> similerProducts = List<ProductModel>.from(
        categoryResponse.data['data']['products']
            .map((e) => ProductModel.fomJson(e))
            .toList(),
      );

      //Extract OTHER similer products, not the one being displayed.
      similerProducts = similerProducts
          .where((e) => e.id != productId)
          .toList();

      //IF the screen is still there, not disposed yet.
      if (!isClosed) {
        emit(
          ProductDetailsLoadedSimilersState(similerProducts: similerProducts),
        );
      }
    } catch (e) {
      //Got an error, fire the state and send the error message if needed.
      if (!isClosed) {
        emit(ProductDetailsErrorSimilersState(errorMessage: e.toString()));
      }
    }
  }
}
