import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardGenericWidget extends StatelessWidget {
  const CardGenericWidget({super.key, required this.child, this.isExpanded = false, this.margin, this.padding});
  final Widget child;
  final bool isExpanded;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  @override
  Widget build(BuildContext context) {
    return Ink(
      padding: padding ?? EdgeInsets.all(Get.height < 700 ? 13 : 15),
      // margin: margin,
      width: isExpanded
          ? double.infinity
          : Get.height < 750
              ? 200
              : 220,
      // height: double.infinity,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: child,
    );
  }
}
