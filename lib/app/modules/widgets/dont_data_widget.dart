import 'dart:ui' as ui;

import 'package:elize/app/modules/utils/my_const.dart';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class DontDataWidget extends StatelessWidget {
  const DontDataWidget({
    super.key,
    required this.svgDir,
    this.textTitle = "No hay datos",
    this.textSubtitle,
    this.height,
    this.width,
    // this.padding,
  });

  final String svgDir;
  final String textTitle;
  final String? textSubtitle;
  final double? height;
  final double? width;
  // final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final radius = BorderRadius.circular(borderRadius);
    final defaultSvgSize = width ?? (Get.height < 750 ? 70.0 : 80.0);

    Widget card = Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: height ?? (Get.height < 750 ? 140 : 155),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: radius,
        color: dark ? context.elize.glass : theme.colorScheme.surface,
        border: Border.all(
          color: dark
              ? ElizePalette.orange.withValues(alpha: .32)
              : theme.colorScheme.outline,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: dark ? .18 : .04),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // A parent can give this empty state less height than the screen
          // would suggest (for example, below a search bar and tabs).
          final compact = constraints.maxHeight.isFinite &&
              constraints.maxHeight < 140;
          final svgSize = compact
              ? (width == null ? 60.0 : width!.clamp(0.0, 60.0).toDouble())
              : defaultSvgSize;
          final spacing = compact ? 4.0 : (Get.height < 750 ? 5.0 : 7.0);

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: svgSize,
                width: svgSize,
                child: SvgPicture.asset(
                  svgDir,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: spacing),
              Text(
                textTitle,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: compact || Get.height < 770 ? 14 : 16,
                  color: Get.theme.colorScheme.onPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              if (textSubtitle != null) ...[
                SizedBox(height: spacing),
                Text(
                  textSubtitle!,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: compact || Get.height < 750 ? 12 : 14,
                    color: Get.theme.colorScheme.primaryContainer,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          );
        },
      ),
    );
    if (!MediaQuery.disableAnimationsOf(context)) {
      card = ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: card,
        ),
      );
    }
    return card;
  }
}
