import 'package:elize/app/data/global_memory.dart';
import 'package:elize/app/modules/utils/my_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardGenericWidget extends StatelessWidget {
  const CardGenericWidget(
      {super.key,
      required this.child,
      this.isExpanded = false,
      this.margin,
      this.padding});
  final Widget child;
  final bool isExpanded;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(15),
      margin: margin,
      width: isExpanded
          ? double.infinity
          : GlobalMemory.to.height < 750
              ? 170
              : 220,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Get.theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: child,
    );
  }
}
