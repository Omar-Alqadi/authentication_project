import 'package:authentication_project/core/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LodingDialog extends StatelessWidget {
  const LodingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Center(
        child: Container(
          height: 100,
          width: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: MyAppColor.backgroundColor,
          ),
          child: Center(
            child: CircularProgressIndicator(color: MyAppColor.primaryColor),
          ),
        ),
      ),
    );
  }
}

void showLoding() {
  Get.dialog(const LodingDialog(), barrierDismissible: false);
}
