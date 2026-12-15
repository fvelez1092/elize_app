import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ShadeContainerWidget extends StatelessWidget {
  const ShadeContainerWidget(
      {super.key,
      required this.text,
      this.style,
      this.color,
      this.padding = const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      this.margin = const EdgeInsets.all(0),
      this.borderRadios});
  final String text;
  final TextStyle? style;
  final Color? color;
  // final bool correction;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final BorderRadiusGeometry? borderRadios;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return Container(
        // width: 10,
        // height: 10,
        margin: margin,
        padding: padding,
        decoration: BoxDecoration(
          color: color ?? Get.theme.colorScheme.onInverseSurface,
          borderRadius: borderRadios ?? BorderRadius.circular(borderRadius),
        ),
        child: Text(
          text,
          style: style ?? TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Get.theme.colorScheme.onSurface),
        ));
  }
}
