import 'package:authentication_project/core/constant/images.dart';
import 'package:authentication_project/core/shared/button.dart';
import 'package:authentication_project/core/shared/my_text_field_widget.dart';
import 'package:authentication_project/core/themes/app_theme.dart';
import 'package:authentication_project/features/auth/controllers/sign_in_controllers.dart';
import 'package:authentication_project/features/auth/views/register_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<SignInControllers>(
        init: SignInControllers(),
        builder: (controller) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(MyAppImages.logo, height: 150),
                // const SizedBox(height: 16,),
                MyTextField(
                  errorText: controller.emailError,
                  icon: Icons.email_outlined,
                  hint: "Email",
                  controller: emailController,
                ),
                const SizedBox(height: 16),
                MyTextField(
                  errorText: controller.passwordError,
                  icon: Icons.key_outlined,
                  hint: "Password",
                  controller: passwordController,
                  isPassword: true,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: MyGenralButton(
                        name: "Login",
                        onTap: () {
                          controller.signIn(
                            email: emailController.text,
                            password: passwordController.text,
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have Account yet?"),
                    TextButton(
                      onPressed: () {
                        Get.to(() => RegisterView());
                        setState(() {});
                      },
                      child: Text(
                        "Create one",
                        style: TextStyle(color: MyAppColor.primaryColor),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
