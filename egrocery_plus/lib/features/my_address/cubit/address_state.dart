part of 'address_cubit.dart';

@immutable
sealed class AddressState {}

final class AddressInitial extends AddressState {}

///While fetching the addresses.
final class AddressLoadingState extends AddressState {}

///After fetching them successfuly.
final class AddressLoadedSuccessState extends AddressState {
  List<AddressModel> addresses;
  AddressLoadedSuccessState({required this.addresses});
}

///IF there are no addresses for this user.
final class AddressEmptyState extends AddressState {}

///Any error may take place.
final class AddressLoadingErrorState extends AddressState {
  String errorMessage;
  AddressLoadingErrorState({required this.errorMessage});
}
