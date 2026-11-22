///This is an extension that tests either a password is valid or not.
extension PasswordValidation on String {
  bool isValidPassword() {
    return RegExp(
      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
    ).hasMatch(this);
  }
}
