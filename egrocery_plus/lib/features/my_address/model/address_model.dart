///Maintains the addresses of the user, from map to object for consistancy.
class AddressModel {
  String? label;
  String? address;
  AddressModel.fromJson(Map<String, dynamic> json) {
    label = json['label'];
    address = json['address'];
  }
}
