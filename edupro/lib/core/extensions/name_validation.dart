///This extension is to test either the user name is valid or not.
extension NameValidation on String {
  bool isValidName() {
    return RegExp(r"^[a-zA-Z0-9_]+ ?[a-zA-Z0-9_]+$").hasMatch(this);
  }
}
