import 'package:flutter/material.dart';

class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key, required this.height});
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/elize_logo2.png',
      // fit: BoxFit.none,
      // width: double.infinity,
      height: height,

      // color: Colors.red.shade100,
    );
  }
}
