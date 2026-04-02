import 'package:authentication_project/core/constant/images.dart';
import 'package:authentication_project/features/auth/controllers/splash_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<SplashScreenController>(
        init: SplashScreenController(),
        builder: (context) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: double.infinity,
              ),
              Image.asset(MyAppImages.logo,height: 200,),
            ],
          );
        }
      ),
    );
  }

  
}