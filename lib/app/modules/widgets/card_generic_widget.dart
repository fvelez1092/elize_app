import 'dart:ui' as ui;

import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardGenericWidget extends StatelessWidget {
  const CardGenericWidget({
    super.key,
    required this.child,
    this.isExpanded = false,
    this.margin,
    this.padding,
  });

  final Widget child;
  final bool isExpanded;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final surfaces = context.elize;
    final radius = BorderRadius.circular(borderRadius);
    final width = isExpanded
        ? double.infinity
        : Get.height < 750
            ? 200.0
            : 220.0;
    final surfaceDecoration =
        surfaces.decoration(radius: borderRadius, highContrast: true);
    final shadow = surfaceDecoration.boxShadow;
    final cardDecoration = surfaceDecoration.copyWith(boxShadow: const []);

    Widget surface = Material(
      type: MaterialType.transparency,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: Ink(
        padding: padding ?? EdgeInsets.all(Get.height < 700 ? 13 : 15),
        width: width,
        decoration: cardDecoration,
        child: child,
      ),
    );
    final blurSigma =
        Theme.of(context).platform == TargetPlatform.iOS ? 26.0 : 20.0;
    surface = ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        blendMode: BlendMode.srcOver,
        filter: ui.ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: surface,
      ),
    );

    return Container(
      width: width,
      decoration: BoxDecoration(borderRadius: radius, boxShadow: shadow),
      child: surface,
    );
  }
}
