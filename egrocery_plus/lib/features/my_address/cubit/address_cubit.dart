import 'package:bloc/bloc.dart';
import 'package:egrocery_plus/core/helpers/hive_helper.dart';
import 'package:egrocery_plus/features/my_address/model/address_model.dart';
import 'package:meta/meta.dart';

part 'address_state.dart';

class AddressCubit extends Cubit<AddressState> {
  AddressCubit() : super(AddressInitial());

  void loadLocations() async {
    emit(AddressLoadingState());
    try {
      var locations = List<Map<String, dynamic>>.from(
        await HiveHelper.loadAddresses(),
      );
      List<AddressModel> addressModels = locations
          .map((e) => AddressModel.fromJson(e))
          .toList();
      if (!isClosed) {
        addressModels.isEmpty
            ? emit(AddressEmptyState())
            : emit(AddressLoadedSuccessState(addresses: addressModels));
      }
    } catch (e) {
      if (!isClosed) {
        emit(AddressLoadingErrorState(errorMessage: e.toString()));
      }
    }
  }
}
