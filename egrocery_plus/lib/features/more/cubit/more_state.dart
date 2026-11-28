part of 'more_cubit.dart';

@immutable
sealed class MoreState {}

final class MoreInitial extends MoreState {}

///While fetching user's data.
final class UserDataLoadingState extends MoreState {}

///The user's data is loaded successfully.
final class UserDataLoadedSuccessfulState extends MoreState {
  UserModel userModel;
  UserDataLoadedSuccessfulState({required this.userModel});
}

///IF we got an error.
final class UserDataErrorState extends MoreState {
  String errorMessage;
  UserDataErrorState({required this.errorMessage});
}