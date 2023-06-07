import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/light_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShadeContainerWidget extends StatelessWidget {
  const ShadeContainerWidget({super.key, required this.text, this.style, this.correction = false, this.padding = const EdgeInsets.symmetric(horizontal: 15, vertical: 10), this.margin = const EdgeInsets.all(0)});
  final String text;
  final TextStyle? style;
  final bool correction;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;


  @override
  Widget build(BuildContext context) {
    return Container(
        // width: 10,
        // height: 10,
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
            color: correction
                ? Get.theme.colorScheme.primary
                : Get.theme.colorScheme.onBackground,
            borderRadius: BorderRadius.circular(borderRadius)),
        child: Text(
          text,
          style: style ??
              const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.titleDrawer),
        ));
  }
}
