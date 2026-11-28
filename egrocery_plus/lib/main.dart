import 'package:egrocery_plus/core/helpers/hive_helper.dart';
import 'package:egrocery_plus/features/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter(); // Initialize Hive
  await Hive.openBox(HiveHelper.userStorageBox); // open the box.
  await HiveHelper.loadKnownEmails(); // load the know emails.

  runApp(const EGrocery());
}

class EGrocery extends StatelessWidget {
  const EGrocery({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home: SplashScreen());
  }
}
