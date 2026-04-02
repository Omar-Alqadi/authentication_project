import 'package:authentication_project/core/errors/exception.dart';
import 'package:authentication_project/core/shared/loding_dialog.dart';
import 'package:authentication_project/features/auth/services/auth_api_servicess.dart';
import 'package:authentication_project/features/auth/views/splash_screen.dart';
import 'package:authentication_project/features/home/views/home_view.dart';
import 'package:get/get.dart';

class SignInControllers extends GetxController {
  final AuthApiServicess _servicess = AuthApiServicess();

  String? emailError;
  String? passwordError;

  Future<void> signIn({required String email, required String password}) async {
    if (email.isEmpty) {
      emailError = "This field is Required";
      update();
      return;
    } else if (password.isEmpty) {
      passwordError = "This field is Required";
      update();
      return;
    }
    try {
      showLoding();
      final response = await _servicess.signIn(
        email: email,
        password: password,
      );
      if (response) {
        Get.to(() => HomeView());
      }
    } on UserNotFoundException {
      emailError = "user-not-found";
      update();
      Get.back();
    } on WrongPasswordException {
      passwordError = "wrong-password";
      update();
      Get.back();
    } catch (e) {
      emailError = "$e";
      update();
      Get.back();
    }
  }

  Future<void> signOut() async {
    final response = await _servicess.signOut();
    if (response) {
      Get.offAll(() => SplashScreen());

    }
  }
}
