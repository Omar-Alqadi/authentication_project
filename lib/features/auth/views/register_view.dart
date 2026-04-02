import 'package:authentication_project/core/constant/images.dart';
import 'package:authentication_project/core/shared/button.dart';
import 'package:authentication_project/core/shared/my_text_field_widget.dart';
import 'package:authentication_project/core/themes/app_theme.dart';
import 'package:authentication_project/features/auth/controllers/register_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: MyAppColor.backgroundColor),
      body: GetBuilder<RegisterController>(
        init: RegisterController(),
        builder: (controller) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Image.asset(MyAppImages.logo, height: 150),
                  const SizedBox(height: 16),
                  Text(
                    "Fill in the Fields to Create new account",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  MyTextField(
                    hint: "Name",
                    icon: Icons.person,
                    controller: nameController,
                  ),
                  const SizedBox(height: 16),
                  MyTextField(
                    errorText: controller.emailError,
                    hint: "Email",
                    icon: Icons.email_outlined,
                    controller: emailController,
                  ),
                  const SizedBox(height: 16),
                  MyTextField(
                    errorText: controller.passwordError,
                    hint: "Password",
                    icon: Icons.key_outlined,
                    controller: passwordController,
                  ),
                  const SizedBox(height: 16),
                  MyGenralButton(
                    name: "Register",
                    onTap: () {
                      controller.createAccount(
                        email: emailController.text,
                        password: passwordController.text,
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have Account "),
                      TextButton(
                        onPressed: () {
                          Get.back();
                          setState(() {});
                        },
                        child: Text(
                          "Login",
                          style: TextStyle(color: MyAppColor.primaryColor),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
