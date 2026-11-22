import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edupro/core/helpers/hive_helper.dart';
import 'package:edupro/features/home/view/lecture_data.dart';
import 'package:edupro/features/signin/signin_screen.dart';
import 'package:edupro/features/splash/splash_screen.dart';
import 'package:edupro/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter(); // Initialize Hive
  await Hive.openBox(HiveHelper.storeBox);

  await Supabase.initialize(
    url: 'https://lutptdxgdwqurqudzeay.supabase.co',
    publishableKey: 'sb_publishable_jShJg-hVY6A3y579prDUIA_FuIH86dS',
  );

  runApp(EduPro());
}

class EduPro extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      home: SplashScreen()
    );
  }
}
