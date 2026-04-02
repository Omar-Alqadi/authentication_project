
import 'package:authentication_project/core/themes/app_theme.dart';
import 'package:flutter/material.dart';

class MyGenralButton extends StatelessWidget {
  final String name;
  final Function() onTap;
  const MyGenralButton({super.key, required this.name, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: MyAppColor.primaryColor,
        ),
        child: Text(
          name,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
