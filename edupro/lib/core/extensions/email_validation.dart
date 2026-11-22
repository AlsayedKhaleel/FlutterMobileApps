///This is for user input email validation.
extension EmailValidation on String {
  bool isValidEmail() {
    return RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+", //TODO: Change this to faculty's domain.
    ).hasMatch(this);
  }
}
