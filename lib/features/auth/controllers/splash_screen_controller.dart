import 'package:authentication_project/features/auth/services/auth_api_servicess.dart';
import 'package:authentication_project/features/auth/views/login_view.dart';
import 'package:authentication_project/features/home/views/home_view.dart';
import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  final AuthApiServicess _servicess = AuthApiServicess();

  Future<void> getUserInfo() async {
    final response = await _servicess.getUserInfo();
    await Future.delayed(Duration(seconds: 2));
    if (response) {
      Get.offAll(() => HomeView());
    } else {
      Get.offAll(() => LoginView());
    }
  }

  @override
  void onInit() {
    getUserInfo();
    super.onInit();
  }
}
