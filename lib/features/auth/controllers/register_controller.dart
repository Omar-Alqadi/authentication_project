// ignore_for_file: unused_local_variable

import 'package:authentication_project/core/errors/exception.dart';
import 'package:authentication_project/core/shared/loding_dialog.dart';
import 'package:authentication_project/features/auth/services/auth_api_servicess.dart';
import 'package:authentication_project/features/home/views/home_view.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  final AuthApiServicess _servicess = AuthApiServicess();
  String? emailError;
  String? passwordError;
  Future<void> createAccount({
    required String email,
    required String password,
  }) async {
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
      final response = await _servicess.createAccount(
        email: email,
        password: password,
      );
      if (response) {
        Get.to(() => HomeView());
      }
    } on EmailAlreadyInUseException {
      emailError = "The account already exists for that email.";
      update();
    } on WeakPasswordException {
      passwordError = "The password provided is too weak.";
      update();
    } catch (e) {
      emailError = "$e";
      update();
    }
  }
}
