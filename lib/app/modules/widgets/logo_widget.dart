import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key, this.height});
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/elize_logo2.png',
      fit: BoxFit.contain,
      width: double.infinity,
      height: Get.height * 0.08,

      // color: Colors.red.shade100,
    );
  }
}
