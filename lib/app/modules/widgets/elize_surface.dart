import 'dart:ui';
import 'package:elize/app/themes/elize_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ElizeBackground extends StatelessWidget {
  const ElizeBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final surfaces = context.elize;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: (dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark)
          .copyWith(
              statusBarColor: Colors.transparent,
              systemNavigationBarColor:
                  dark ? ElizePalette.graphite : ElizePalette.cream),
      child: Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: surfaces.top),
          DecoratedBox(
              decoration: BoxDecoration(gradient: surfaces.lowerCornerGlow)),
          DecoratedBox(
              decoration: BoxDecoration(gradient: surfaces.upperCornerGlow)),
          child,
        ],
      ),
    );
  }
}

/// Use blur only for limited foreground surfaces, not full-screen lists.
class ElizeGlass extends StatelessWidget {
  const ElizeGlass(
      {super.key,
      required this.child,
      this.padding,
      this.margin,
      this.radius = 20,
      this.smoked = false,
      this.highContrast = false,
      this.blur = false});
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double radius;
  final bool smoked;
  final bool highContrast;
  final bool blur;

  @override
  Widget build(BuildContext context) {
    final tokens = context.elize;
    final surfaceDecoration = tokens.decoration(
      radius: radius,
      smoke: smoked,
      highContrast: highContrast,
    );
    Widget content = Container(
      decoration: surfaceDecoration.copyWith(boxShadow: const []),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (!smoked)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: radius * 1.5,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(radius),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: tokens.isDark
                          ? const [Color(0x26FFD8B7), Color(0x00FFD8B7)]
                          : const [Color(0x48FFFFFF), Color(0x00FFFFFF)],
                    ),
                  ),
                ),
              ),
            ),
          Padding(padding: padding ?? EdgeInsets.zero, child: child),
        ],
      ),
    );
    if (blur) {
      final blurSigma =
          Theme.of(context).platform == TargetPlatform.iOS ? 26.0 : 20.0;
      content = ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: BackdropFilter(
          blendMode: BlendMode.srcOver,
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: content,
        ),
      );
    }
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          boxShadow: surfaceDecoration.boxShadow,
        ),
        child: content,
      ),
    );
  }
}
