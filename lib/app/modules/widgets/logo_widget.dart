import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key, required this.height});
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/elize_logo.png',
      // fit: BoxFit.contain,
      // width: Get.width * 0.7,
      height: height,
      // color: Colors.red.shade100,
    );
  }
}
