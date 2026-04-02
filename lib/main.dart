import 'package:authentication_project/core/themes/app_theme.dart';
import 'package:authentication_project/features/auth/views/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(scaffoldBackgroundColor: MyAppColor.backgroundColor),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
