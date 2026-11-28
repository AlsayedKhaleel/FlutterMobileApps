import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:egrocery_plus/core/helpers/api_helper.dart';
import 'package:egrocery_plus/core/helpers/hive_helper.dart';
import 'package:egrocery_plus/features/more/model/user_model.dart';
import 'package:meta/meta.dart';

part 'more_state.dart';

class MoreCubit extends Cubit<MoreState> {
  MoreCubit() : super(MoreInitial());

  /// Loading the user's data from the API.
  void loadingUserData() async {
    emit(UserDataLoadingState());
    try {
      String userEmail = await HiveHelper.getEmail();
      String userPassword = await HiveHelper.getPassword();

      Response response = await ApiHelper.userLogin(
        email: userEmail,
        password: userPassword,
      );
      var userModel = UserModel.fromJson(
        Map<String, dynamic>.from(response.data['data']['user']),
      );
      
      // This is not the best way, but this is because the API doesn't give me the flexability i want.
      userModel.password = userPassword;
      if (!isClosed) {
        emit(UserDataLoadedSuccessfulState(userModel: userModel));
      }
    } catch (e) {
      if (!isClosed) {
        emit(UserDataErrorState(errorMessage: e.toString()));
      }
    }
  }
}
