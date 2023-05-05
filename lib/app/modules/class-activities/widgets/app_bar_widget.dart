import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppBarWidget extends StatelessWidget {
  const AppBarWidget(
      {super.key, required this.text, required this.onPressedBack});

  final String text;

  final Function() onPressedBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
      ),
      width: double.infinity,
      height: 50,
      decoration: const BoxDecoration(
          // color: Get.theme.colorScheme.secondary,
          border: Border(
              bottom: BorderSide(color: ColorsApp.lineDrawer, width: 2))),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: IconButton(
              onPressed: onPressedBack,
              icon: Icon(
                // remove padding
                // splashColor: Colors.transparent,
                // focusColor: Colors.transparent,
            
                // onPressed: onPressedBack,
                // icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 25,
                color: Get.theme.colorScheme.primary,
                // ),
                // more weight
                // weight: 50,
                // fill: 15,
                // grade: 25,
              ),
            ),
          ),
          // CENTER
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            bottom: 0,
            child: Center(
              child: Text(
                text,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: ColorsApp.textAppBarSection),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
