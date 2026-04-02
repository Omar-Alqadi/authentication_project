import 'package:authentication_project/core/shared/button.dart';
import 'package:authentication_project/features/auth/controllers/sign_in_controllers.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: GetBuilder<SignInControllers>(
        init: SignInControllers(),
        builder: (controller) {
          return Center(
            child: MyGenralButton(
              name: "Logout",
              onTap: () async {
                controller.signOut();
              },
            ),
          );
        },
      ),
    );
  }
}
