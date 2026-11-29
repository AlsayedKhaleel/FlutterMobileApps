import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  // The box will store all that data inside.
  static final String storeBox = "storeBox";
  static final String _onboardingKey = "_onboardingKey";
  static final String _departmentKey = "_departmentKey";

  /// call it when we won't enter the onboarding screen again.
  static void skipOnboardingScreen() async {

    await Hive.box(storeBox).put(_onboardingKey, false);
  }

  /// check either to enter the onboarding or not.
  static Future<bool> enterOnboarding() async {
    return await Hive.box(storeBox).get(_onboardingKey) == null ||
        await Hive.box(storeBox).get(_onboardingKey);
  }

  /// Store student's department.
  static void storeDepartment(String dpt) async {
    await Hive.box(storeBox).put(_departmentKey, dpt);
  }

  /// get student's department back.
  static Future<String?> getDepartment() async {
    return await Hive.box(storeBox).get(_departmentKey);
  }
}
