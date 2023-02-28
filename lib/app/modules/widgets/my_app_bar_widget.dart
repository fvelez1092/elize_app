import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      height: 60,
      color: Get.theme.colorScheme.surface,
      child: Row(
        children: <Widget>[
          //  image from assets
          Image(
            image: AssetImage('assets/images/elizelogo.png'),
            height: 40,
          ),
          Spacer(),
          Icon(
            Icons.people,
            color: Get.theme.colorScheme.onSurface,
            size: 25,
          ),
        ],
      ),
    );
  }
}
