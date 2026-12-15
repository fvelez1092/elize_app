import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ContainerTag extends StatelessWidget {
  const ContainerTag(
      {super.key, required this.child, this.color, this.onPressed, this.padding, this.tag = true, this.borderRadius});
  final Widget child;
  final Color? color;
  final VoidCallback? onPressed;
  final EdgeInsets? padding;
  final bool tag;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    Theme.of(context); // Subscribe legacy Get.theme consumers to theme updates.
    return onPressed != null
        ? GestureDetector(
            onTap: onPressed,
            child: _buildTag(),
          )
        : _buildTag();
  }

  Widget _buildTag() {
    return tag
        ? Container(
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: color ?? Get.theme.colorScheme.surface,
              borderRadius: borderRadius ?? BorderRadius.circular(50),
              // border: Border.all(
              //   color: madePayment.idestadoMovimiento == 2
              //       ? ColorsApp.success
              //       : Get.theme.colorScheme.onSurface,
              //   width: 2,
              // ),
            ),
            child: child)
        : child;
  }
}
